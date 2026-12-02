// ============================================================
// Wheels Alpes - Entrega 3 - RFC3
// Perfil comparativo de conductores por universidad.
// Para una universidad: cada conductor con su calificacion promedio,
// total de resenas, % de resenas con respuesta, el promedio de las zonas
// donde opera y si esta por debajo de ese promedio zonal.
// Ejecutar en mongosh. Cambiar el parametro universidadId.
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");
const universidadId = 1;   // UNIVERSIDADES.ID_UNIVERSIDAD (1 = Universidad de los Andes)

const pipelineRFC3 = [
  // 1. Solo resenas publicadas (las eliminadas no cuentan en la reputacion publica)
  { $match: { estado: "publicada" } },
  // 2. Dos calculos en paralelo sobre los mismos documentos
  { $facet: {
      // 2a. Promedio de calificacion de cada zona tarifaria (todas las universidades)
      zonas: [
        { $group: { _id: "$zona_tarifaria_origen", promedio_zona: { $avg: "$calificacion" } } }
      ],
      // 2b. Indicadores de cada conductor de la universidad seleccionada
      conductores: [
        { $match: { universidad_conductor_id: universidadId } },
        { $group: {
            _id: "$conductor_documento",
            conductor_nombre: { $first: "$conductor_nombre" },
            calificacion_promedio: { $avg: "$calificacion" },
            total_resenas: { $sum: 1 },
            resenas_con_respuesta: { $sum: { $cond: [ { $ne: [ { $ifNull: ["$respuesta", null] }, null ] }, 1, 0 ] } },
            zonas_resenas: { $push: "$zona_tarifaria_origen" }
        } }
      ]
  } },
  // 3. Un documento por conductor, conservando la tabla de promedios por zona
  { $unwind: "$conductores" },
  // 4. Promedio zonal de referencia: promedio de las zonas en que el conductor recibio sus resenas
  { $project: {
      _id: 0,
      conductor_documento: "$conductores._id",
      conductor_nombre: "$conductores.conductor_nombre",
      zonas: { $setUnion: ["$conductores.zonas_resenas", []] },
      calificacion_promedio: "$conductores.calificacion_promedio",
      total_resenas: "$conductores.total_resenas",
      resenas_con_respuesta: "$conductores.resenas_con_respuesta",
      promedio_zonal: { $avg: { $map: {
          input: "$conductores.zonas_resenas", as: "z",
          in: { $arrayElemAt: [
                  { $map: { input: { $filter: { input: "$zonas", as: "x", cond: { $eq: ["$$x._id", "$$z"] } } },
                            as: "m", in: "$$m.promedio_zona" } }, 0 ] }
      } } }
  } },
  // 5. Porcentajes, redondeo y bandera de "por debajo del promedio zonal"
  { $project: {
      conductor_documento: 1, conductor_nombre: 1, zonas: 1, total_resenas: 1,
      calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
      porcentaje_con_respuesta: { $round: [ { $multiply: [ { $divide: ["$resenas_con_respuesta", "$total_resenas"] }, 100 ] }, 1 ] },
      promedio_zonal: { $round: ["$promedio_zonal", 2] },
      diferencia_vs_zona: { $round: [ { $subtract: ["$calificacion_promedio", "$promedio_zonal"] }, 2 ] },
      por_debajo_promedio_zonal: { $lt: ["$calificacion_promedio", "$promedio_zonal"] }
  } },
  // 6. Mejores primero
  { $sort: { calificacion_promedio: -1, total_resenas: -1, conductor_documento: 1 } }
];

const resultadoRFC3 = wa.resenas_conductores.aggregate(pipelineRFC3).toArray();
print("RFC3 - Universidad " + universidadId + " - conductores: " + resultadoRFC3.length);
printjson(resultadoRFC3);
