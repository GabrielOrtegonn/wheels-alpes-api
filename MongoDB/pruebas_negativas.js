// Pruebas de validacion negativas para la coleccion.
// Ejecutar DE A UNA en mongosh; deben fallar con code 121.
const wa = db.getSiblingDB("ISIS2304D24202620");
// calificacion 8 (fuera del rango)
wa.resenas_conductores.insertOne({
  _id:"PRUEBA_INVALIDA_RF1_CALIFICACION",viaje_id:1,
  pasajero_documento:"WA000021",conductor_documento:"WA000001",
  pasajero_nombre:"Pasajero de prueba",calificacion:8,
  comentario:"Prueba de validacion",fecha_creacion:new Date(),estado:"publicada"
});
// PROBAR APARTE: comentario faltante
wa.resenas_conductores.insertOne({
  _id:"PRUEBA_INVALIDA_SIN_COMENTARIO",viaje_id:1,
  pasajero_documento:"WA000021",conductor_documento:"WA000001",
  pasajero_nombre:"Pasajero de prueba",calificacion:4,
  fecha_creacion:new Date(),estado:"publicada"
});
