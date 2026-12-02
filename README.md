# WheelsAlpes_API — base de integracion para Entrega 3

Contiene API FastAPI + PyMongo para RF1-RF9, RFC3, RFA1 y RFA2. **La API es un punto de partida:**
antes de afirmar que RF1 esta terminado, hay que configurar MongoDB,
la clave privada de APEX, validar en Oracle y probar persistencia real.

## Archivos
- `main.py`: endpoints REST.
  - Pasajeros (RF1-RF5): `POST /resenas`, `GET /resenas` (publico), `GET /mis-resenas`,
    `PATCH /resenas/{id}`, `DELETE /resenas/{id}`.
  - Conductores (RF6-RF9): `POST /calificaciones`, `GET /pasajeros/{doc}/calificaciones` (publico),
    `GET /conductor/resenas`, `PUT /resenas/{id}/respuesta`, `DELETE /conductor/resenas/{id}`,
    `PATCH /conductor/resenas/{id}/destacada`.
  - Consultas: `GET /consultas/rfc1?desde=&hasta=&zona=`, `GET /consultas/rfc2?conductor=&anio=`,
    `GET /consultas/rfc3?universidad_id=`, `GET /consultas/rfa1?desde=&hasta=`,
    `GET /consultas/rfa2?desde=&hasta=`.
- `consultas.py`: pipelines de agregacion de RFC1, RFC2, RFC3, RFA1 y RFA2.
- `database.py`: conexion con MongoDB usando variables de entorno.
- `requirements.txt`: dependencias.
- `.env.example`: plantilla sin credenciales reales.
- `.gitignore`: impide subir `.env` al repositorio.

## Preparacion
1. Abre esta carpeta en VS Code.
2. Copia `.env.example` como `.env` y completa los valores con tus
   **propias** credenciales (no los compartas ni los subas a GitHub).
3. En un entorno que tenga Python (por ejemplo Anaconda Prompt), ejecuta:
   `python -m pip install -r requirements.txt`
4. Inicia localmente: `python -m uvicorn main:app --reload`
   En Render: build `pip install -r requirements.txt`, start `uvicorn main:app --host 0.0.0.0 --port $PORT`.
5. Abre `http://127.0.0.1:8000/health` para confirmar que el servidor arranco.

## Puntos criticos para uso con Oracle APEX
- **No** llama directamente desde el navegador a endpoints privados.
- Una accion/process *server-side* de Oracle APEX debe: autenticar el usuario
  con `APP_USER`, verificar contra Oracle que la solicitud esta aceptada y el
  viaje completado, obtener el conductor real y los atributos de consulta,
  luego llamar `POST /resenas` por **HTTPS**.
- La clave de cabecera `X-API-Key` debe almacenarse exclusivamente en el
  servidor APEX mediante Web Credential/servicio seguro.
- `X-App-User` debe establecerse con el `APP_USER` real del servidor APEX,
  nunca con un elemento editable por el pasajero.
- La API autentica solicitudes de servidor APEX con una clave compartida,
  pero no verifica Oracle por si misma. Nunca la expongas con la clave en JS.
- Un endpoint `GET /resenas` es publico segun RF4 y omite los documentos de identidad.
- Hay que crear el **indice unico compuesto** de MongoDB para
  `(viaje_id, pasajero_documento, conductor_documento)`. Sin el indice, una
  carrera de escrituras concurrentes podria crear duplicados.
- En despliegue, Oracle APEX Cloud debe poder acceder a la URL HTTPS de
  la API, y el servidor de API debe poder acceder al MongoDB universitario.
  Estos accesos aun no estan verificados.

## Estado
- Preparado: codigo fuente inicial, endpoints y validaciones de tipos.
- Pendiente: configurar URI, comprobar autorizaciones de Mongo, crear esquema
  e indice con Gabriel, desplegar URL HTTPS, integrar APEX e incluir pruebas.
