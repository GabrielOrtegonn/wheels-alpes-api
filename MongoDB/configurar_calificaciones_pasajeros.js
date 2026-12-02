// ============================================================
// Wheels Alpes - Entrega 3 - Coleccion calificaciones_pasajeros
// Crea la coleccion, su esquema de validacion y sus indices.
// Ejecutar en mongosh (pestana >_MONGOSH de Compass).
// Es idempotente: si la coleccion ya existe, solo actualiza el validador.
// No borra documentos ni toca eventos / comentarios_bares.
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");

const validadorCalificaciones = {
  $jsonSchema: {
    bsonType: "object",
    title: "Calificacion de un conductor a un pasajero (RF6)",
    required: ["viaje_id", "conductor_documento", "pasajero_documento",
               "calificacion", "fecha_creacion"],
    properties: {
      viaje_id:            { bsonType: ["int", "long"], minimum: 1,
                             description: "ID_VIAJE del recorrido completado en Oracle" },
      conductor_documento: { bsonType: "string", minLength: 1, maxLength: 40,
                             description: "ESTUDIANTES.DOCUMENTO del conductor que califica" },
      pasajero_documento:  { bsonType: "string", minLength: 1, maxLength: 40,
                             description: "ESTUDIANTES.DOCUMENTO del pasajero calificado" },
      calificacion:        { bsonType: ["int", "long"], minimum: 1, maximum: 5,
                             description: "Estrellas de 1 a 5, obligatoria" },
      comentario:          { bsonType: ["string", "null"], maxLength: 300,
                             description: "Comentario breve opcional del conductor" },
      fecha_creacion:      { bsonType: "date",
                             description: "Fecha de registro de la calificacion" }
    }
  },
  // Regla adicional: un conductor no puede calificarse a si mismo
  $expr: { $ne: ["$conductor_documento", "$pasajero_documento"] }
};

if (!wa.getCollectionNames().includes("calificaciones_pasajeros")) {
  wa.createCollection("calificaciones_pasajeros", {
    validator: validadorCalificaciones,
    validationLevel: "strict",
    validationAction: "error"
  });
  print("Coleccion calificaciones_pasajeros creada con validador.");
} else {
  wa.runCommand({
    collMod: "calificaciones_pasajeros",
    validator: validadorCalificaciones,
    validationLevel: "strict",
    validationAction: "error"
  });
  print("Coleccion calificaciones_pasajeros ya existia: validador actualizado.");
}

// RF6: un conductor no puede calificar dos veces al mismo pasajero en el mismo viaje
wa.calificaciones_pasajeros.createIndex(
  { viaje_id: 1, conductor_documento: 1, pasajero_documento: 1 },
  { unique: true, name: "uq_viaje_conductor_pasajero" }
);
// Perfil publico del pasajero y tablero RFA2 (calificaciones recibidas por fecha)
wa.calificaciones_pasajeros.createIndex(
  { pasajero_documento: 1, fecha_creacion: -1 },
  { name: "ix_pasajero_fecha" }
);
// Historial de calificaciones hechas por un conductor
wa.calificaciones_pasajeros.createIndex(
  { conductor_documento: 1, fecha_creacion: -1 },
  { name: "ix_conductor_fecha" }
);

// Indices de apoyo en resenas_conductores para RF7-RF9, RFC3 y RFA1/RFA2
// (no cambian el validador ni los datos, solo aceleran las consultas)
wa.resenas_conductores.createIndex(
  { conductor_documento: 1, estado: 1, fecha_creacion: -1 },
  { name: "ix_conductor_estado_fecha" }
);
wa.resenas_conductores.createIndex(
  { universidad_conductor_id: 1, estado: 1 },
  { name: "ix_universidad_estado" }
);
wa.resenas_conductores.createIndex(
  { pasajero_documento: 1, fecha_creacion: -1 },
  { name: "ix_pasajero_fecha" }
);

// Verificacion
printjson(wa.getCollectionInfos({ name: "calificaciones_pasajeros" })[0].options);
printjson(wa.calificaciones_pasajeros.getIndexes().map(i => i.name));
printjson(wa.resenas_conductores.getIndexes().map(i => i.name));
