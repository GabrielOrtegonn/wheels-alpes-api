// Copia de respaldo RECONSTRUIDA de las inserciones reportadas.
// NO volver a ejecutar sobre la misma base sin verificar: causaria E11000 por indice unico.
// MongoDB Compass/mongosh: base ISIS2304D24202620.
const wa = db.getSiblingDB("ISIS2304D24202620");
wa.resenas_conductores.insertMany([
  {
    _id: "RFC1_DEMO_02",
    viaje_id: 6,
    pasajero_documento: "WA000036",
    conductor_documento: "WA000002",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante002 Prueba002",
    calificacion: 5,
    comentario: "Excelente experiencia.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_03",
    viaje_id: 11,
    pasajero_documento: "WA000051",
    conductor_documento: "WA000003",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante003 Prueba003",
    calificacion: 4,
    comentario: "Buen conductor.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_04",
    viaje_id: 16,
    pasajero_documento: "WA000066",
    conductor_documento: "WA000004",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante004 Prueba004",
    calificacion: 3,
    comentario: "Experiencia aceptable.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_05",
    viaje_id: 21,
    pasajero_documento: "WA000081",
    conductor_documento: "WA000005",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante005 Prueba005",
    calificacion: 5,
    comentario: "Muy buen servicio.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_06",
    viaje_id: 26,
    pasajero_documento: "WA000096",
    conductor_documento: "WA000006",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante006 Prueba006",
    calificacion: 4,
    comentario: "Viaje tranquilo.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_07",
    viaje_id: 31,
    pasajero_documento: "WA000111",
    conductor_documento: "WA000007",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante007 Prueba007",
    calificacion: 5,
    comentario: "Conductor puntual.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_08",
    viaje_id: 36,
    pasajero_documento: "WA000126",
    conductor_documento: "WA000008",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante008 Prueba008",
    calificacion: 3,
    comentario: "Servicio normal.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_09",
    viaje_id: 41,
    pasajero_documento: "WA000141",
    conductor_documento: "WA000009",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante009 Prueba009",
    calificacion: 4,
    comentario: "Buena experiencia.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC1_DEMO_10",
    viaje_id: 46,
    pasajero_documento: "WA000156",
    conductor_documento: "WA000010",
    pasajero_nombre: "Pasajero de prueba",
    conductor_nombre: "Estudiante010 Prueba010",
    calificacion: 2,
    comentario: "El servicio puede mejorar.",
    fecha_creacion: ISODate("2026-11-20T10:00:00Z"),
    estado: "publicada"
  }
]);
