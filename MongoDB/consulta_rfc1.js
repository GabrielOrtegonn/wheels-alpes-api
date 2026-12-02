// ============================================================
// Wheels Alpes - Entrega 3 - RFC1
// Top 10 conductores por calificacion promedio en un periodo,
// con filtro opcional por zona tarifaria de origen.
// El nombre y los viajes completados del periodo se cruzan con Oracle en APEX.
// Ejecutar en mongosh. Cambiar desde, hasta y zona ("" = todas).
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");
const desde = ISODate("2026-01-01T00:00:00Z");
const hasta = ISODate("2027-01-01T00:00:00Z");   // exclusivo
const zona  = "Zona Norte";                       // "" para todas las zonas

const filtroRFC1 = { estado: "publicada", fecha_creacion: { $gte: desde, $lt: hasta } };
if (zona) filtroRFC1.zona_tarifaria_origen = zona;

const pipelineRFC1 = [
  { $match: filtroRFC1 },
  { $group: { _id: "$conductor_documento",
              conductor_nombre: { $first: "$conductor_nombre" },
              calificacion_promedio: { $avg: "$calificacion" },
              total_resenas: { $sum: 1 } } },
  { $project: { _id: 0, conductor_documento: "$_id", conductor_nombre: 1, total_resenas: 1,
                calificacion_promedio: { $round: ["$calificacion_promedio", 2] } } },
  { $sort: { calificacion_promedio: -1, total_resenas: -1, conductor_documento: 1 } },
  { $limit: 10 }
];

print("RFC1 - Top 10 conductores - zona: " + (zona || "Todas"));
printjson(wa.resenas_conductores.aggregate(pipelineRFC1).toArray());
