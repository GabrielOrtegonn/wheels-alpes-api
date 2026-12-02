// Copia de respaldo RECONSTRUIDA de las inserciones reportadas.
// NO volver a ejecutar sobre la misma base sin verificar: causaria E11000 por indice unico.
// MongoDB Compass/mongosh: base ISIS2304D24202620.
const wa = db.getSiblingDB("ISIS2304D24202620");
wa.resenas_conductores.insertMany([
  {
    _id: "RFC2_DEMO_01",
    viaje_id: 1,
    pasajero_documento: "WA000022",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 4,
    comentario: "Buen viaje y conductor puntual.",
    fecha_creacion: ISODate("2026-08-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC2_DEMO_02",
    viaje_id: 1,
    pasajero_documento: "WA000023",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 5,
    comentario: "Excelente experiencia.",
    fecha_creacion: ISODate("2026-08-21T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC2_DEMO_03",
    viaje_id: 2,
    pasajero_documento: "WA000024",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 3,
    comentario: "El servicio estuvo bien.",
    fecha_creacion: ISODate("2026-09-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC2_DEMO_04",
    viaje_id: 2,
    pasajero_documento: "WA000025",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 4,
    comentario: "Buena experiencia en general.",
    fecha_creacion: ISODate("2026-09-21T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC2_DEMO_05",
    viaje_id: 3,
    pasajero_documento: "WA000027",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 5,
    comentario: "Muy buen conductor.",
    fecha_creacion: ISODate("2026-10-20T10:00:00Z"),
    estado: "publicada"
  },
  {
    _id: "RFC2_DEMO_06",
    viaje_id: 3,
    pasajero_documento: "WA000028",
    conductor_documento: "WA000001",
    pasajero_nombre: "Pasajero de prueba",
    calificacion: 4,
    comentario: "Viaje cómodo y tranquilo.",
    fecha_creacion: ISODate("2026-10-21T10:00:00Z"),
    estado: "publicada"
  }
]);
