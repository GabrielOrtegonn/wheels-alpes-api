"""API REST del modulo de reputacion de Wheels Alpes (RF1-RF9, RFC3, RFA1, RFA2).

La autenticacion y la validacion de participacion en viajes se hacen en
Oracle APEX. Solo procesos de servidor APEX deben llamar rutas privadas.
Nunca enviar APEX_API_KEY al navegador ni a JavaScript del cliente.
"""
import os
import secrets
from datetime import date, datetime, time, timedelta, timezone
from typing import Annotated, Literal

from bson import ObjectId
from bson.errors import InvalidId
from fastapi import Depends, FastAPI, Header, HTTPException, Query
from pydantic import BaseModel, ConfigDict, Field, StrictInt, field_validator
from pymongo import DESCENDING, ASCENDING
from pymongo.errors import DuplicateKeyError, PyMongoError
from dotenv import load_dotenv

from consultas import pipeline_rfa1, pipeline_rfa2, pipeline_rfc1, pipeline_rfc2, pipeline_rfc3
from database import get_calificaciones, get_resenas

load_dotenv()
app = FastAPI(title="Wheels Alpes - Reputacion", version="1.0.0")


class ResenaNueva(BaseModel):
    model_config = ConfigDict(extra="forbid")
    viaje_id: Annotated[StrictInt, Field(gt=0)]
    conductor_documento: str = Field(min_length=1, max_length=40)
    pasajero_nombre: str = Field(min_length=1, max_length=150)
    conductor_nombre: str | None = Field(default=None, max_length=150)
    calificacion: Annotated[StrictInt, Field(ge=1, le=5)]
    comentario: str = Field(min_length=1, max_length=1000)
    universidad_conductor_id: int | None = None
    zona_tarifaria_origen: str = Field(default="Sin clasificar", max_length=100)
    fecha_viaje: datetime | None = None

    @field_validator("comentario", "pasajero_nombre", "conductor_documento")
    @classmethod
    def no_espacios(cls, valor: str) -> str:
        if not valor.strip():
            raise ValueError("El texto no puede estar vacio")
        return valor.strip()


class ResenaEdicion(BaseModel):
    model_config = ConfigDict(extra="forbid")
    calificacion: Annotated[StrictInt, Field(ge=1, le=5)] | None = None
    comentario: str | None = Field(default=None, min_length=1, max_length=1000)

    @field_validator("comentario")
    @classmethod
    def no_espacios(cls, valor: str | None) -> str | None:
        if valor is not None and not valor.strip():
            raise ValueError("El comentario no puede estar vacio")
        return valor.strip() if valor is not None else None


def usuario_apex(
    x_api_key: Annotated[str | None, Header(alias="X-API-Key")] = None,
    x_app_user: Annotated[str | None, Header(alias="X-App-User")] = None,
) -> str:
    """Admite exclusivamente llamadas de servidor con clave compartida.

    Debe desplegarse tras HTTPS. El servidor APEX obtiene el usuario desde
    APP_USER y lo manda en la cabecera, no desde un campo editable.
    """
    clave_esperada = os.getenv("APEX_API_KEY", "")
    if (
        len(clave_esperada) < 32
        or not x_api_key
        or not secrets.compare_digest(x_api_key, clave_esperada)
    ):
        raise HTTPException(status_code=401, detail="No autorizado")
    if not x_app_user or not x_app_user.strip():
        raise HTTPException(status_code=401, detail="Falta identidad autenticada")
    return x_app_user.strip().upper()


def mongo_id(valor: str):
    """Acepta ObjectId (documentos creados por la API) o _id de texto (datos de prueba)."""
    if not valor or len(valor) > 100:
        raise HTTPException(status_code=400, detail="Identificador invalido")
    try:
        return ObjectId(valor)
    except (InvalidId, TypeError):
        return valor


def public_view(doc: dict) -> dict:
    """Solo campos destinados al perfil publico, no documentos de identidad."""
    return {
        "id": str(doc["_id"]),
        "pasajero_nombre": doc.get("pasajero_nombre"),
        "calificacion": doc.get("calificacion"),
        "comentario": doc.get("comentario"),
        "fecha_creacion": doc.get("fecha_creacion"),
        "votos_utiles": doc.get("votos_utiles", 0),
        "respuesta": doc.get("respuesta"),
    }


def private_view(doc: dict) -> dict:
    copia = dict(doc)
    copia["id"] = str(copia.pop("_id"))
    return copia


@app.get("/health")
def health():
    return {"estado": "ok", "servicio": "Wheels Alpes - API"}


@app.post("/resenas", status_code=201)
def crear_resena(datos: ResenaNueva, usuario: str = Depends(usuario_apex)):
    # APEX debe verificar en Oracle viaje completado, solicitud aceptada,
    # identidad y conductor correspondiente antes de hacer esta peticion.
    if datos.conductor_documento.strip().upper() == usuario:
        raise HTTPException(status_code=400, detail="No puedes reseñarte a ti mismo")
    col = get_resenas()
    filtro = {
        "viaje_id": datos.viaje_id,
        "pasajero_documento": usuario,
        "conductor_documento": datos.conductor_documento.strip().upper(),
    }
    # Comprobacion amistosa, complementada por indice unico en MongoDB.
    if col.find_one(filtro, {"_id": 1}):
        raise HTTPException(status_code=409, detail="Ya existe una reseña para ese viaje")
    documento = {
        **datos.model_dump(),
        **filtro,
        "fecha_creacion": datetime.now(timezone.utc),
        "fecha_edicion": None,
        "estado": "publicada",
        "destacada": False,
        "votos_utiles": 0,
        "respuesta": None,
        "fecha_eliminacion": None,
        "eliminada_por": None,
    }
    try:
        resultado = col.insert_one(documento)
    except DuplicateKeyError:
        raise HTTPException(status_code=409, detail="Ya existe una reseña para ese viaje")
    return {"id": str(resultado.inserted_id), "mensaje": "Reseña creada"}


@app.get("/resenas")
def listar_resenas_publicas(
    conductor_documento: str = Query(min_length=1),
    orden: Literal["fecha", "utilidad"] = "fecha",
    pagina: int = Query(default=1, ge=1),
    tamanio: int = Query(default=10, ge=1, le=50),
):
    col = get_resenas()
    filtro = {"conductor_documento": conductor_documento.strip().upper(), "estado": "publicada"}
    ordenar = [("fecha_creacion", DESCENDING), ("_id", DESCENDING)]
    if orden == "utilidad":
        ordenar = [("votos_utiles", DESCENDING), ("fecha_creacion", DESCENDING)]
    docs = col.find(filtro).sort(ordenar).skip((pagina-1)*tamanio).limit(tamanio)
    return {"pagina": pagina, "total": col.count_documents(filtro), "items": [public_view(d) for d in docs]}


@app.get("/mis-resenas")
def mis_resenas(usuario: str = Depends(usuario_apex)):
    col = get_resenas()
    docs = col.find({"pasajero_documento": usuario}).sort("fecha_creacion", DESCENDING).limit(200)
    return {"items": [private_view(d) for d in docs]}


@app.patch("/resenas/{id_resena}")
def editar_resena(id_resena: str, datos: ResenaEdicion, usuario: str = Depends(usuario_apex)):
    cambios = datos.model_dump(exclude_none=True)
    if not cambios:
        raise HTTPException(status_code=400, detail="No se enviaron cambios")
    cambios["fecha_edicion"] = datetime.now(timezone.utc)
    resultado = get_resenas().update_one(
        {"_id": mongo_id(id_resena), "pasajero_documento": usuario, "estado": "publicada"},
        {"$set": cambios},
    )
    if not resultado.matched_count:
        raise HTTPException(status_code=404, detail="Reseña no disponible para editar")
    return {"mensaje": "Reseña actualizada"}


@app.delete("/resenas/{id_resena}")
def eliminar_resena(id_resena: str, usuario: str = Depends(usuario_apex)):
    resultado = get_resenas().update_one(
        {"_id": mongo_id(id_resena), "pasajero_documento": usuario, "estado": "publicada"},
        {"$set": {
            "estado": "eliminada", "fecha_eliminacion": datetime.now(timezone.utc),
            "eliminada_por": usuario,
        }},
    )
    if not resultado.matched_count:
        raise HTTPException(status_code=404, detail="Reseña no disponible para eliminar")
    return {"mensaje": "Reseña eliminada del perfil publico"}


# =====================================================================
#  Parte de conductores (RF6-RF9) y consultas RFC3, RFA1, RFA2
# =====================================================================

class CalificacionNueva(BaseModel):
    model_config = ConfigDict(extra="forbid")
    viaje_id: Annotated[StrictInt, Field(gt=0)]
    pasajero_documento: str = Field(min_length=1, max_length=40)
    calificacion: Annotated[StrictInt, Field(ge=1, le=5)]
    comentario: str | None = Field(default=None, max_length=300)

    @field_validator("pasajero_documento")
    @classmethod
    def mayusculas(cls, valor: str) -> str:
        if not valor.strip():
            raise ValueError("Falta el pasajero")
        return valor.strip().upper()

    @field_validator("comentario")
    @classmethod
    def comentario_opcional(cls, valor: str | None) -> str | None:
        if valor is None or not valor.strip():
            return None
        return valor.strip()


class RespuestaConductor(BaseModel):
    model_config = ConfigDict(extra="forbid")
    texto: str = Field(min_length=1, max_length=1000)

    @field_validator("texto")
    @classmethod
    def no_vacio(cls, valor: str) -> str:
        if not valor.strip():
            raise ValueError("La respuesta no puede estar vacia")
        return valor.strip()


class Destacar(BaseModel):
    model_config = ConfigDict(extra="forbid")
    destacada: bool


def rango_fechas(desde: date | None, hasta: date | None) -> tuple[datetime, datetime]:
    """Convierte fechas del filtro a [desde, hasta+1 dia) en UTC."""
    inicio = datetime.combine(desde or date(2000, 1, 1), time.min, tzinfo=timezone.utc)
    fin = datetime.combine(hasta or date(2100, 1, 1), time.min, tzinfo=timezone.utc) + timedelta(days=1)
    if fin <= inicio:
        raise HTTPException(status_code=400, detail="La fecha final debe ser posterior a la inicial")
    return inicio, fin


def estado_visible(doc: dict) -> str:
    if doc.get("estado") == "eliminada":
        return "eliminada"
    return "destacada" if doc.get("destacada") else "publicada"


# ---------- RF6: el conductor califica a un pasajero ----------
@app.post("/calificaciones", status_code=201)
def calificar_pasajero(datos: CalificacionNueva, usuario: str = Depends(usuario_apex)):
    # APEX ya verifico en Oracle que el viaje esta completado, que el conductor
    # autenticado maneja ese viaje y que el pasajero tiene solicitud aceptada.
    if datos.pasajero_documento == usuario:
        raise HTTPException(status_code=400, detail="No puedes calificarte a ti mismo")
    documento = {
        "viaje_id": datos.viaje_id,
        "conductor_documento": usuario,
        "pasajero_documento": datos.pasajero_documento,
        "calificacion": datos.calificacion,
        "comentario": datos.comentario,
        "fecha_creacion": datetime.now(timezone.utc),
    }
    try:
        resultado = get_calificaciones().insert_one(documento)
    except DuplicateKeyError:
        raise HTTPException(status_code=409, detail="Ya calificaste a este pasajero en ese viaje")
    return {"id": str(resultado.inserted_id), "mensaje": "Calificacion registrada"}


# ---------- RF6: perfil publico del pasajero ----------
@app.get("/pasajeros/{pasajero_documento}/calificaciones")
def perfil_publico_pasajero(pasajero_documento: str,
                            pagina: int = Query(default=1, ge=1),
                            tamanio: int = Query(default=10, ge=1, le=50)):
    col = get_calificaciones()
    filtro = {"pasajero_documento": pasajero_documento.strip().upper()}
    resumen = list(col.aggregate([
        {"$match": filtro},
        {"$group": {"_id": None, "promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}},
    ]))
    docs = (col.find(filtro, {"_id": 0, "conductor_documento": 0})
               .sort("fecha_creacion", DESCENDING).skip((pagina - 1) * tamanio).limit(tamanio))
    return {
        "pasajero_documento": filtro["pasajero_documento"],
        "calificacion_promedio": round(resumen[0]["promedio"], 2) if resumen else None,
        "total": resumen[0]["total"] if resumen else 0,
        "pagina": pagina,
        "items": list(docs),
    }


# ---------- RF9: resenas recibidas por el conductor autenticado ----------
@app.get("/conductor/resenas")
def resenas_recibidas(orden: Literal["fecha", "calificacion"] = "fecha",
                      usuario: str = Depends(usuario_apex)):
    ordenar = [("fecha_creacion", DESCENDING), ("_id", DESCENDING)]
    if orden == "calificacion":
        ordenar = [("calificacion", DESCENDING), ("fecha_creacion", DESCENDING)]
    docs = get_resenas().find({"conductor_documento": usuario}).sort(ordenar).limit(500)
    items = []
    for d in docs:
        respuesta = d.get("respuesta")
        items.append({
            "id": str(d["_id"]),
            "viaje_id": d.get("viaje_id"),
            "pasajero_nombre": d.get("pasajero_nombre"),
            "calificacion": d.get("calificacion"),
            "comentario": d.get("comentario"),
            "fecha_creacion": d.get("fecha_creacion"),
            "estado": estado_visible(d),
            "destacada": bool(d.get("destacada")),
            "votos_utiles": d.get("votos_utiles", 0),
            "respondida": respuesta is not None,
            "respuesta_texto": respuesta.get("texto") if respuesta else None,
            "respuesta_fecha": respuesta.get("fecha_creacion") if respuesta else None,
            "fecha_eliminacion": d.get("fecha_eliminacion"),
            "eliminada_por": ("conductor" if d.get("eliminada_por") == usuario
                              else ("pasajero" if d.get("eliminada_por") else None)),
        })
    return {"conductor_documento": usuario, "total": len(items), "items": items}


# ---------- RF7: agregar o editar la respuesta publica ----------
@app.put("/resenas/{id_resena}/respuesta")
def responder_resena(id_resena: str, datos: RespuestaConductor, usuario: str = Depends(usuario_apex)):
    col = get_resenas()
    filtro = {"_id": mongo_id(id_resena), "conductor_documento": usuario, "estado": "publicada"}
    actual = col.find_one(filtro, {"respuesta": 1})
    if not actual:
        raise HTTPException(status_code=404, detail="Reseña no encontrada en tu perfil")
    ahora = datetime.now(timezone.utc)
    previa = actual.get("respuesta")
    respuesta = {
        "texto": datos.texto,
        "fecha_creacion": previa["fecha_creacion"] if previa else ahora,
        "fecha_edicion": ahora if previa else None,
    }
    col.update_one(filtro, {"$set": {"respuesta": respuesta}})
    return {"mensaje": "Respuesta actualizada" if previa else "Respuesta publicada"}


# ---------- RF8: el conductor elimina una resena de su perfil ----------
@app.delete("/conductor/resenas/{id_resena}")
def eliminar_resena_conductor(id_resena: str, usuario: str = Depends(usuario_apex)):
    resultado = get_resenas().update_one(
        {"_id": mongo_id(id_resena), "conductor_documento": usuario, "estado": "publicada"},
        {"$set": {"estado": "eliminada", "destacada": False,
                  "fecha_eliminacion": datetime.now(timezone.utc), "eliminada_por": usuario}},
    )
    if not resultado.matched_count:
        raise HTTPException(status_code=404, detail="Reseña no disponible para eliminar")
    return {"mensaje": "Reseña eliminada de tu perfil por violar las politicas de convivencia"}


# ---------- RF9: marcar o desmarcar una resena como destacada ----------
@app.patch("/conductor/resenas/{id_resena}/destacada")
def destacar_resena(id_resena: str, datos: Destacar, usuario: str = Depends(usuario_apex)):
    resultado = get_resenas().update_one(
        {"_id": mongo_id(id_resena), "conductor_documento": usuario, "estado": "publicada"},
        {"$set": {"destacada": datos.destacada}},
    )
    if not resultado.matched_count:
        raise HTTPException(status_code=404, detail="Reseña no disponible")
    return {"mensaje": "Reseña destacada" if datos.destacada else "Reseña sin destacar"}


# ---------- RFC3: comparativo de conductores por universidad ----------
@app.get("/consultas/rfc3")
def consulta_rfc3(universidad_id: int = Query(gt=0), usuario: str = Depends(usuario_apex)):
    try:
        items = list(get_resenas().aggregate(pipeline_rfc3(universidad_id)))
    except PyMongoError:
        raise HTTPException(status_code=503, detail="No fue posible consultar MongoDB")
    return {"universidad_id": universidad_id, "items": items}


# ---------- RFA1: tablero del conductor autenticado ----------
@app.get("/consultas/rfa1")
def consulta_rfa1(desde: date | None = None, hasta: date | None = None,
                  usuario: str = Depends(usuario_apex)):
    inicio, fin = rango_fechas(desde, hasta)
    try:
        resultado = list(get_resenas().aggregate(pipeline_rfa1(usuario, inicio, fin)))
    except PyMongoError:
        raise HTTPException(status_code=503, detail="No fue posible consultar MongoDB")
    return resultado[0] if resultado else {"indicadores": {"conductor_documento": usuario}, "evolucion_mensual": []}


# ---------- RFA2: tablero del pasajero autenticado ----------
@app.get("/consultas/rfa2")
def consulta_rfa2(desde: date | None = None, hasta: date | None = None,
                  usuario: str = Depends(usuario_apex)):
    inicio, fin = rango_fechas(desde, hasta)
    try:
        resultado = list(get_resenas().aggregate(pipeline_rfa2(usuario, inicio, fin)))
    except PyMongoError:
        raise HTTPException(status_code=503, detail="No fue posible consultar MongoDB")
    return resultado[0] if resultado else {"pasajero_documento": usuario}


# ---------- RFC1: top 10 conductores por calificacion ----------
@app.get("/consultas/rfc1")
def consulta_rfc1(desde: date | None = None, hasta: date | None = None,
                  zona: str | None = Query(default=None, max_length=50),
                  usuario: str = Depends(usuario_apex)):
    inicio, fin = rango_fechas(desde, hasta)
    zona = zona.strip() if zona and zona.strip() and zona.strip().upper() != "TODAS" else None
    try:
        items = list(get_resenas().aggregate(pipeline_rfc1(inicio, fin, zona)))
    except PyMongoError:
        raise HTTPException(status_code=503, detail="No fue posible consultar MongoDB")
    return {"zona": zona or "Todas", "items": items}


# ---------- RFC2: evolucion mensual de la reputacion de un conductor ----------
@app.get("/consultas/rfc2")
def consulta_rfc2(conductor: str = Query(min_length=1, max_length=40),
                  anio: int = Query(ge=2000, le=2100),
                  usuario: str = Depends(usuario_apex)):
    try:
        items = list(get_resenas().aggregate(pipeline_rfc2(conductor.strip().upper(), anio)))
    except PyMongoError:
        raise HTTPException(status_code=503, detail="No fue posible consultar MongoDB")
    return {"conductor_documento": conductor.strip().upper(), "anio": anio, "items": items}
