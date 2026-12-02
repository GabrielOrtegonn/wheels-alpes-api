// Respaldo de coleccion, validacion e indice. NO ejecutar sin revisar
// permisos y datos de la base autorizada. No hace drop de documentos.
const wa = db.getSiblingDB("ISIS2304D24202620");
const validator = {
  "$jsonSchema": {
    "bsonType": "object",
    "required": [
      "viaje_id",
      "pasajero_documento",
      "conductor_documento",
      "pasajero_nombre",
      "calificacion",
      "comentario",
      "fecha_creacion",
      "estado"
    ],
    "properties": {
      "viaje_id": {
        "bsonType": [
          "int",
          "long"
        ],
        "minimum": 1
      },
      "pasajero_documento": {
        "bsonType": "string",
        "minLength": 1
      },
      "conductor_documento": {
        "bsonType": "string",
        "minLength": 1
      },
      "pasajero_nombre": {
        "bsonType": "string",
        "minLength": 1
      },
      "conductor_nombre": {
        "bsonType": "string"
      },
      "universidad_conductor_id": {
        "bsonType": [
          "int",
          "long",
          "null"
        ]
      },
      "zona_tarifaria_origen": {
        "bsonType": "string"
      },
      "fecha_viaje": {
        "bsonType": [
          "date",
          "null"
        ]
      },
      "fecha_creacion": {
        "bsonType": "date"
      },
      "fecha_edicion": {
        "bsonType": [
          "date",
          "null"
        ]
      },
      "calificacion": {
        "bsonType": [
          "int",
          "long"
        ],
        "minimum": 1,
        "maximum": 5
      },
      "comentario": {
        "bsonType": "string",
        "minLength": 1,
        "maxLength": 1000,
        "pattern": "\\S"
      },
      "estado": {
        "enum": [
          "publicada",
          "eliminada"
        ]
      },
      "destacada": {
        "bsonType": "bool"
      },
      "votos_utiles": {
        "bsonType": [
          "int",
          "long"
        ],
        "minimum": 0
      },
      "respuesta": {
        "bsonType": [
          "object",
          "null"
        ],
        "properties": {
          "texto": {
            "bsonType": "string",
            "minLength": 1
          },
          "fecha_creacion": {
            "bsonType": "date"
          },
          "fecha_edicion": {
            "bsonType": [
              "date",
              "null"
            ]
          }
        }
      },
      "fecha_eliminacion": {
        "bsonType": [
          "date",
          "null"
        ]
      },
      "eliminada_por": {
        "bsonType": [
          "string",
          "null"
        ]
      }
    }
  }
};
if (!wa.getCollectionNames().includes("resenas_conductores")) {
  wa.createCollection("resenas_conductores", {validator: validator, validationLevel:"strict", validationAction:"error"});
} else {
  wa.runCommand({collMod:"resenas_conductores",validator:validator,validationLevel:"strict",validationAction:"error"});
}
wa.resenas_conductores.createIndex(
  {viaje_id:1,pasajero_documento:1,conductor_documento:1},
  {unique:true,name:"uq_viaje_pasajero_conductor"}
);
