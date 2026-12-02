// ============================================================
// Wheels Alpes - Entrega 3 - RFA1
// Tablero de reputacion de un conductor, filtrable por rango de fechas.
// Indicadores: calificacion promedio general, total de resenas recibidas,
// % de resenas respondidas, numero de resenas eliminadas y evolucion
// mensual de la calificacion promedio.
// Ejecutar en mongosh. Cambiar conductor, desde y hasta.
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");
const conductor = "WA000010";
const desde = ISODate("2026-08-01T00:00:00Z");
const hasta = ISODate("2026-12-01T00:00:00Z");   // exclusivo

const pipelineRFA1 = [
  // 1. Todas las resenas recibidas por el conductor en el rango (publicadas y eliminadas)
  { $match: { conductor_documento: conductor, fecha_creacion: { $gte: desde, $lt: hasta } } },
  // 2. Indicadores generales y evolucion mensual en una sola pasada
  { $facet: {
      indicadores: [
        { $group: {
            _id: "$conductor_documento",
            conductor_nombre: { $first: "$conductor_nombre" },
            total_resenas_recibidas: { $sum: 1 },
            // el promedio solo usa las publicadas (las eliminadas salen del perfil publico)
            calificacion_promedio: { $avg: { $cond: [ { $eq: ["$estado", "publicada"] }, "$calificacion", null ] } },
            resenas_publicadas: { $sum: { $cond: [ { $eq: ["$estado", "publicada"] }, 1, 0 ] } },
            resenas_respondidas: { $sum: { $cond: [ { $ne: [ { $ifNull: ["$respuesta", null] }, null ] }, 1, 0 ] } },
            resenas_eliminadas: { $sum: { $cond: [ { $eq: ["$estado", "eliminada"] }, 1, 0 ] } },
            eliminadas_por_el_conductor: { $sum: { $cond: [ { $and: [ { $eq: ["$estado", "eliminada"] },
                                                                      { $eq: ["$eliminada_por", "$conductor_documento"] } ] }, 1, 0 ] } },
            resenas_destacadas: { $sum: { $cond: [ { $eq: ["$destacada", true] }, 1, 0 ] } }
        } },
        { $project: {
            _id: 0, conductor_documento: "$_id", conductor_nombre: 1,
            total_resenas_recibidas: 1, resenas_publicadas: 1, resenas_respondidas: 1,
            resenas_eliminadas: 1, eliminadas_por_el_conductor: 1, resenas_destacadas: 1,
            calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
            porcentaje_respondidas: { $round: [ { $multiply: [ { $divide: ["$resenas_respondidas", "$total_resenas_recibidas"] }, 100 ] }, 1 ] }
        } }
      ],
      evolucion_mensual: [
        { $match: { estado: "publicada" } },
        { $group: {
            _id: { $dateToString: { format: "%Y-%m", date: "$fecha_creacion" } },
            calificacion_promedio: { $avg: "$calificacion" },
            total_resenas: { $sum: 1 }
        } },
        { $project: { _id: 0, mes: "$_id", total_resenas: 1,
                      calificacion_promedio: { $round: ["$calificacion_promedio", 2] } } },
        { $sort: { mes: 1 } }
      ]
  } },
  // 3. Un solo documento de salida para el tablero
  { $project: {
      indicadores: { $ifNull: [ { $arrayElemAt: ["$indicadores", 0] },
                                { conductor_documento: conductor, total_resenas_recibidas: 0 } ] },
      evolucion_mensual: 1
  } }
];

print("RFA1 - Tablero del conductor " + conductor);
printjson(wa.resenas_conductores.aggregate(pipelineRFA1).toArray()[0]);
