class CitaObstetricia {
  final String id;
  final String nombrePaciente;
  final String fecha;
  final String hora;
  final String motivo;

  CitaObstetricia({
    required this.id,
    required this.nombrePaciente,
    required this.fecha,
    required this.hora,
    required this.motivo,
  });

  factory CitaObstetricia.fromJson(Map<String, dynamic> json, String id) {
    return CitaObstetricia(
      id: id,
      nombrePaciente: json['nombrePaciente'] ?? '',
      fecha: json['fecha'] ?? '',
      hora: json['hora'] ?? '',
      motivo: json['motivo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombrePaciente': nombrePaciente,
      'fecha': fecha,
      'hora': hora,
      'motivo': motivo,
    };
  }
}
