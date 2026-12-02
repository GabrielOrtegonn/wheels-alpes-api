// ============================================================
// Wheels Alpes - Entrega 3 - RFA2
// Tablero de reputacion de un pasajero, filtrable por rango de fechas.
// Indicadores: total de resenas escritas, calificacion promedio otorgada
// a los conductores, resenas que recibieron respuesta y calificacion
// promedio recibida de los conductores (coleccion calificaciones_pasajeros).
// Ejecutar en mongosh. Cambiar pasajero, desde y hasta.
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");
const pasajero = "WA000068";
const desde = ISODate("2026-08-01T00:00:00Z");
const hasta = ISODate("2026-12-01T00:00:00Z");   // exclusivo

const pipelineRFA2 = [
  // 1. Resenas escritas por el pasajero en el rango
  { $match: { pasajero_documento: pasajero, fecha_creacion: { $gte: desde, $lt: hasta } } },
  // 2. Indicadores de las resenas escritas ($facet devuelve un documento aunque no haya resenas)
  { $facet: {
      escritas: [
        { $group: {
            _id: null,
            total_resenas_escritas: { $sum: 1 },
            resenas_publicadas: { $sum: { $cond: [ { $eq: ["$estado", "publicada"] }, 1, 0 ] } },
            resenas_eliminadas: { $sum: { $cond: [ { $eq: ["$estado", "eliminada"] }, 1, 0 ] } },
            calificacion_promedio_otorgada: { $avg: "$calificacion" },
            resenas_con_respuesta: { $sum: { $cond: [ { $ne: [ { $ifNull: ["$respuesta", null] }, null ] }, 1, 0 ] } }
        } }
      ]
  } },
  // 3. Calificaciones que el pasajero recibio de los conductores (otra coleccion)
  { $lookup: {
      from: "calificaciones_pasajeros",
      pipeline: [
        { $match: { pasajero_documento: pasajero, fecha_creacion: { $gte: desde, $lt: hasta } } },
        { $group: { _id: null,
                    calificacion_promedio_recibida: { $avg: "$calificacion" },
                    total_calificaciones_recibidas: { $sum: 1 } } }
      ],
      as: "recibidas"
  } },
  // 4. Evolucion mensual de la calificacion recibida (para la grafica del tablero)
  { $lookup: {
      from: "calificaciones_pasajeros",
      pipeline: [
        { $match: { pasajero_documento: pasajero, fecha_creacion: { $gte: desde, $lt: hasta } } },
        { $group: { _id: { $dateToString: { format: "%Y-%m", date: "$fecha_creacion" } },
                    calificacion_promedio: { $avg: "$calificacion" }, total: { $sum: 1 } } },
        { $project: { _id: 0, mes: "$_id", total: 1, calificacion_promedio: { $round: ["$calificacion_promedio", 2] } } },
        { $sort: { mes: 1 } }
      ],
      as: "evolucion_recibida"
  } },
  // 5. Documento final del tablero
  { $project: {
      _id: 0,
      pasajero_documento: pasajero,
      total_resenas_escritas:         { $ifNull: [ { $arrayElemAt: ["$escritas.total_resenas_escritas", 0] }, 0 ] },
      resenas_publicadas:             { $ifNull: [ { $arrayElemAt: ["$escritas.resenas_publicadas", 0] }, 0 ] },
      resenas_eliminadas:             { $ifNull: [ { $arrayElemAt: ["$escritas.resenas_eliminadas", 0] }, 0 ] },
      calificacion_promedio_otorgada: { $round: [ { $arrayElemAt: ["$escritas.calificacion_promedio_otorgada", 0] }, 2 ] },
      resenas_con_respuesta:          { $ifNull: [ { $arrayElemAt: ["$escritas.resenas_con_respuesta", 0] }, 0 ] },
      calificacion_promedio_recibida: { $round: [ { $arrayElemAt: ["$recibidas.calificacion_promedio_recibida", 0] }, 2 ] },
      total_calificaciones_recibidas: { $ifNull: [ { $arrayElemAt: ["$recibidas.total_calificaciones_recibidas", 0] }, 0 ] },
      evolucion_recibida: 1
  } }
];

print("RFA2 - Tablero del pasajero " + pasajero);
printjson(wa.resenas_conductores.aggregate(pipelineRFA2).toArray()[0]);
