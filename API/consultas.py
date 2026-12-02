"""Pipelines de agregacion de Wheels Alpes (RFC3, RFA1, RFA2).

Son los mismos pipelines de los scripts MongoDB/consulta_rfc3.js,
consulta_rfa1.js y consulta_rfa2.js, pero parametrizados para la API.
"""
from datetime import datetime

CON_RESPUESTA = {"$cond": [{"$ne": [{"$ifNull": ["$respuesta", None]}, None]}, 1, 0]}


def pipeline_rfc3(universidad_id: int) -> list:
    return [
        {"$match": {"estado": "publicada"}},
        {"$facet": {
            "zonas": [
                {"$group": {"_id": "$zona_tarifaria_origen", "promedio_zona": {"$avg": "$calificacion"}}}
            ],
            "conductores": [
                {"$match": {"universidad_conductor_id": universidad_id}},
                {"$group": {
                    "_id": "$conductor_documento",
                    "conductor_nombre": {"$first": "$conductor_nombre"},
                    "calificacion_promedio": {"$avg": "$calificacion"},
                    "total_resenas": {"$sum": 1},
                    "resenas_con_respuesta": {"$sum": CON_RESPUESTA},
                    "zonas_resenas": {"$push": "$zona_tarifaria_origen"},
                }},
            ],
        }},
        {"$unwind": "$conductores"},
        {"$project": {
            "_id": 0,
            "conductor_documento": "$conductores._id",
            "conductor_nombre": "$conductores.conductor_nombre",
            "zonas": {"$setUnion": ["$conductores.zonas_resenas", []]},
            "calificacion_promedio": "$conductores.calificacion_promedio",
            "total_resenas": "$conductores.total_resenas",
            "resenas_con_respuesta": "$conductores.resenas_con_respuesta",
            "promedio_zonal": {"$avg": {"$map": {
                "input": "$conductores.zonas_resenas", "as": "z",
                "in": {"$arrayElemAt": [
                    {"$map": {"input": {"$filter": {"input": "$zonas", "as": "x",
                                                    "cond": {"$eq": ["$$x._id", "$$z"]}}},
                              "as": "m", "in": "$$m.promedio_zona"}}, 0]},
            }}},
        }},
        {"$project": {
            "conductor_documento": 1, "conductor_nombre": 1, "zonas": 1, "total_resenas": 1,
            "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
            "porcentaje_con_respuesta": {"$round": [{"$multiply": [
                {"$divide": ["$resenas_con_respuesta", "$total_resenas"]}, 100]}, 1]},
            "promedio_zonal": {"$round": ["$promedio_zonal", 2]},
            "diferencia_vs_zona": {"$round": [{"$subtract": ["$calificacion_promedio", "$promedio_zonal"]}, 2]},
            "por_debajo_promedio_zonal": {"$lt": ["$calificacion_promedio", "$promedio_zonal"]},
        }},
        {"$sort": {"calificacion_promedio": -1, "total_resenas": -1, "conductor_documento": 1}},
    ]


def pipeline_rfa1(conductor: str, desde: datetime, hasta: datetime) -> list:
    publicada = {"$eq": ["$estado", "publicada"]}
    eliminada = {"$eq": ["$estado", "eliminada"]}
    return [
        {"$match": {"conductor_documento": conductor, "fecha_creacion": {"$gte": desde, "$lt": hasta}}},
        {"$facet": {
            "indicadores": [
                {"$group": {
                    "_id": "$conductor_documento",
                    "conductor_nombre": {"$first": "$conductor_nombre"},
                    "total_resenas_recibidas": {"$sum": 1},
                    "calificacion_promedio": {"$avg": {"$cond": [publicada, "$calificacion", None]}},
                    "resenas_publicadas": {"$sum": {"$cond": [publicada, 1, 0]}},
                    "resenas_respondidas": {"$sum": CON_RESPUESTA},
                    "resenas_eliminadas": {"$sum": {"$cond": [eliminada, 1, 0]}},
                    "eliminadas_por_el_conductor": {"$sum": {"$cond": [
                        {"$and": [eliminada, {"$eq": ["$eliminada_por", "$conductor_documento"]}]}, 1, 0]}},
                    "resenas_destacadas": {"$sum": {"$cond": [{"$eq": ["$destacada", True]}, 1, 0]}},
                }},
                {"$project": {
                    "_id": 0, "conductor_documento": "$_id", "conductor_nombre": 1,
                    "total_resenas_recibidas": 1, "resenas_publicadas": 1, "resenas_respondidas": 1,
                    "resenas_eliminadas": 1, "eliminadas_por_el_conductor": 1, "resenas_destacadas": 1,
                    "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
                    "porcentaje_respondidas": {"$round": [{"$multiply": [
                        {"$divide": ["$resenas_respondidas", "$total_resenas_recibidas"]}, 100]}, 1]},
                }},
            ],
            "evolucion_mensual": [
                {"$match": {"estado": "publicada"}},
                {"$group": {"_id": {"$dateToString": {"format": "%Y-%m", "date": "$fecha_creacion"}},
                            "calificacion_promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
                {"$project": {"_id": 0, "mes": "$_id", "total_resenas": 1,
                              "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]}}},
                {"$sort": {"mes": 1}},
            ],
        }},
        {"$project": {
            "indicadores": {"$ifNull": [{"$arrayElemAt": ["$indicadores", 0]},
                                        {"conductor_documento": conductor, "total_resenas_recibidas": 0}]},
            "evolucion_mensual": 1,
        }},
    ]


def pipeline_rfa2(pasajero: str, desde: datetime, hasta: datetime) -> list:
    rango = {"pasajero_documento": pasajero, "fecha_creacion": {"$gte": desde, "$lt": hasta}}
    primero = lambda campo: {"$arrayElemAt": [campo, 0]}
    return [
        {"$match": rango},
        {"$facet": {
            "escritas": [
                {"$group": {
                    "_id": None,
                    "total_resenas_escritas": {"$sum": 1},
                    "resenas_publicadas": {"$sum": {"$cond": [{"$eq": ["$estado", "publicada"]}, 1, 0]}},
                    "resenas_eliminadas": {"$sum": {"$cond": [{"$eq": ["$estado", "eliminada"]}, 1, 0]}},
                    "calificacion_promedio_otorgada": {"$avg": "$calificacion"},
                    "resenas_con_respuesta": {"$sum": CON_RESPUESTA},
                }},
            ],
        }},
        {"$lookup": {
            "from": "calificaciones_pasajeros",
            "pipeline": [
                {"$match": rango},
                {"$group": {"_id": None,
                            "calificacion_promedio_recibida": {"$avg": "$calificacion"},
                            "total_calificaciones_recibidas": {"$sum": 1}}},
            ],
            "as": "recibidas",
        }},
        {"$lookup": {
            "from": "calificaciones_pasajeros",
            "pipeline": [
                {"$match": rango},
                {"$group": {"_id": {"$dateToString": {"format": "%Y-%m", "date": "$fecha_creacion"}},
                            "calificacion_promedio": {"$avg": "$calificacion"}, "total": {"$sum": 1}}},
                {"$project": {"_id": 0, "mes": "$_id", "total": 1,
                              "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]}}},
                {"$sort": {"mes": 1}},
            ],
            "as": "evolucion_recibida",
        }},
        {"$project": {
            "_id": 0,
            "pasajero_documento": pasajero,
            "total_resenas_escritas": {"$ifNull": [primero("$escritas.total_resenas_escritas"), 0]},
            "resenas_publicadas": {"$ifNull": [primero("$escritas.resenas_publicadas"), 0]},
            "resenas_eliminadas": {"$ifNull": [primero("$escritas.resenas_eliminadas"), 0]},
            "calificacion_promedio_otorgada": {"$round": [primero("$escritas.calificacion_promedio_otorgada"), 2]},
            "resenas_con_respuesta": {"$ifNull": [primero("$escritas.resenas_con_respuesta"), 0]},
            "calificacion_promedio_recibida": {"$round": [primero("$recibidas.calificacion_promedio_recibida"), 2]},
            "total_calificaciones_recibidas": {"$ifNull": [primero("$recibidas.total_calificaciones_recibidas"), 0]},
            "evolucion_recibida": 1,
        }},
    ]


def pipeline_rfc1(desde: datetime, hasta: datetime, zona: str | None) -> list:
    filtro = {"estado": "publicada", "fecha_creacion": {"$gte": desde, "$lt": hasta}}
    if zona:
        filtro["zona_tarifaria_origen"] = zona
    return [
        {"$match": filtro},
        {"$group": {"_id": "$conductor_documento",
                    "conductor_nombre": {"$first": "$conductor_nombre"},
                    "calificacion_promedio": {"$avg": "$calificacion"},
                    "total_resenas": {"$sum": 1}}},
        {"$project": {"_id": 0, "conductor_documento": "$_id", "conductor_nombre": 1, "total_resenas": 1,
                      "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]}}},
        {"$sort": {"calificacion_promedio": -1, "total_resenas": -1, "conductor_documento": 1}},
        {"$limit": 10},
    ]


def pipeline_rfc2(conductor: str, anio: int) -> list:
    return [
        {"$match": {"conductor_documento": conductor, "estado": "publicada",
                    "fecha_creacion": {"$gte": datetime(anio, 1, 1), "$lt": datetime(anio + 1, 1, 1)}}},
        {"$group": {"_id": {"$month": "$fecha_creacion"},
                    "calificacion_promedio": {"$avg": "$calificacion"}, "total_resenas": {"$sum": 1}}},
        {"$project": {"_id": 0, "mes": "$_id", "total_resenas": 1,
                      "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]}}},
        {"$sort": {"mes": 1}},
    ]
