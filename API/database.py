"""Conexion de Wheels Alpes a MongoDB. Credenciales solo mediante variables de entorno."""
import os
from functools import lru_cache
from dotenv import load_dotenv
from pymongo import MongoClient

load_dotenv()


@lru_cache(maxsize=1)
def get_database():
    uri = os.getenv("MONGO_URI", "").strip()
    if not uri or "USUARIO:CLAVE" in uri:
        raise RuntimeError("Configura MONGO_URI en el archivo .env")
    client = MongoClient(uri, serverSelectionTimeoutMS=5000)
    return client[os.getenv("MONGO_DB", "ISIS2304D24202620")]


def get_resenas():
    return get_database()["resenas_conductores"]


def get_calificaciones():
    return get_database()["calificaciones_pasajeros"]
