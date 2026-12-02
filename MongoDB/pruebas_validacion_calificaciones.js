// ============================================================
// Wheels Alpes - Entrega 3 - Escenario de prueba 1
// Pruebas del esquema de validacion de calificaciones_pasajeros (RF6)
// y prueba de edicion invalida sobre resenas_conductores (RF2).
// Pegar completo en mongosh: cada prueba muestra si paso o no.
// ============================================================
const wa = db.getSiblingDB("ISIS2304D24202620");
const cal = wa.calificaciones_pasajeros;

function prueba(nombre, esperado, fn) {
  try {
    const r = fn();
    const ok = esperado === "acepta";
    print((ok ? "[OK]   " : "[FALLO]") + " " + nombre + " -> aceptado");
    if (r) printjson(r);
  } catch (e) {
    const ok = esperado !== "acepta";
    print((ok ? "[OK]   " : "[FALLO]") + " " + nombre + " -> rechazado | code " + e.code + " | " + e.errmsg);
  }
}

const base = {
  viaje_id: 1,
  conductor_documento: "WA000001",
  pasajero_documento: "WA000021",
  calificacion: 4,
  comentario: "Pasajero puntual y respetuoso.",
  fecha_creacion: new Date()
};

// --- RF6: documentos que NO cumplen el esquema (deben fallar con code 121) ---
prueba("P1 calificacion 0 (fuera de rango)", "rechaza",
  () => cal.insertOne({ ...base, calificacion: 0 }));

prueba("P2 calificacion 6 (fuera de rango)", "rechaza",
  () => cal.insertOne({ ...base, calificacion: 6 }));

prueba("P3 calificacion decimal 4.5", "rechaza",
  () => cal.insertOne({ ...base, calificacion: 4.5 }));

prueba("P4 sin pasajero_documento (campo obligatorio)", "rechaza",
  () => { const d = { ...base }; delete d.pasajero_documento; return cal.insertOne(d); });

prueba("P5 comentario de mas de 300 caracteres", "rechaza",
  () => cal.insertOne({ ...base, comentario: "x".repeat(301) }));

prueba("P6 fecha_creacion como texto y no como fecha", "rechaza",
  () => cal.insertOne({ ...base, fecha_creacion: "2026-11-30" }));

prueba("P7 conductor se califica a si mismo", "rechaza",
  () => cal.insertOne({ ...base, pasajero_documento: "WA000001" }));

// --- RF6: documento valido y duplicado ---
prueba("P8 calificacion valida (comentario opcional omitido)", "acepta",
  () => { const d = { ...base, calificacion: 5 }; delete d.comentario; return cal.insertOne(d); });

prueba("P9 calificar otra vez al mismo pasajero en el mismo viaje (E11000)", "rechaza",
  () => cal.insertOne({ ...base, calificacion: 3 }));

// --- RF2: edicion de una resena que deja el documento invalido ---
const r = wa.resenas_conductores.findOne({ estado: "publicada" }, { _id: 1 });
prueba("P10 RF2 editar resena con calificacion 9", "rechaza",
  () => wa.resenas_conductores.updateOne({ _id: r._id }, { $set: { calificacion: 9 } }));

prueba("P11 RF2 editar resena dejando el comentario vacio", "rechaza",
  () => wa.resenas_conductores.updateOne({ _id: r._id }, { $set: { comentario: "   " } }));

print("Documentos en calificaciones_pasajeros: " + cal.countDocuments());
