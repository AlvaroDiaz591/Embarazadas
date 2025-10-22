import 'package:firebase_database/firebase_database.dart';
import '../model/cita_obstetricia.dart';

class CitaObstetriciaController {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref(
    'citas_obstetricia',
  );

  Future<void> agregarCita(CitaObstetricia cita) async {
    final nuevaRef = _dbRef.push();
    await nuevaRef.set(cita.toJson());
  }

  Future<void> actualizarCita(CitaObstetricia cita) async {
    await _dbRef.child(cita.id).set(cita.toJson());
  }

  Future<void> eliminarCita(String id) async {
    await _dbRef.child(id).remove();
  }

  Stream<List<CitaObstetricia>> obtenerCitas() {
    return _dbRef.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.entries
          .map(
            (e) => CitaObstetricia.fromJson(
              Map<String, dynamic>.from(e.value),
              e.key,
            ),
          )
          .toList();
    });
  }
}
