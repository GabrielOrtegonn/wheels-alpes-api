// RFC2 — evolución mensual de las reseñas publicadas. Probado en mongosh.
// Cambiar conductor y anio para una consulta concreta.
const waDB = db.getSiblingDB("ISIS2304D24202620");
const conductor = "WA000001", anio = 2026;
waDB.resenas_conductores.aggregate([
  {$match: {conductor_documento: conductor, estado: "publicada",
    fecha_creacion: {$gte: ISODate(`${anio}-01-01T00:00:00Z`),
                     $lt: ISODate(`${anio+1}-01-01T00:00:00Z`)}}},
  {$group: {_id: {$month: "$fecha_creacion"},
    calificacion_promedio: {$avg: "$calificacion"},
    total_resenas: {$sum: 1}}},
  {$project: {_id:0,mes:"$_id",calificacion_promedio:{$round:["$calificacion_promedio",2]},total_resenas:1}},
  {$sort:{mes:1}}
]);
