import 'package:flutter/material.dart';
import '../controller/cita_obstetricia_controller.dart';
import '../model/cita_obstetricia.dart';

class CitaObstetriciaView extends StatefulWidget {
  const CitaObstetriciaView({super.key});

  @override
  State<CitaObstetriciaView> createState() => _CitaObstetriciaViewState();
}

class _CitaObstetriciaViewState extends State<CitaObstetriciaView> {
  final CitaObstetriciaController _controller = CitaObstetriciaController();
  final _formKey = GlobalKey<FormState>();
  String nombrePaciente = '';
  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;
  String motivo = '';

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox.expand(
          child: Image.asset('lib/images/Embarazada.jpg', fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.black.withOpacity(0.5),
          appBar: AppBar(
            title: const Text('Agendar Cita Obstetricia'),
            backgroundColor: Colors.deepPurple.withOpacity(0.7),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Nombre del paciente',
                            filled: true,
                            fillColor: Colors.white70,
                          ),
                          validator:
                              (value) =>
                                  value == null || value.isEmpty
                                      ? 'Campo requerido'
                                      : null,
                          onSaved: (value) => nombrePaciente = value ?? '',
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () async {
                            final now = DateTime.now();
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: now,
                              firstDate: now,
                              lastDate: DateTime(now.year + 2),
                              builder: (context, child) {
                                return Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme: ColorScheme.light(
                                      primary: Colors.deepPurple,
                                    ),
                                  ),
                                  child: child!,
                                );
                              },
                            );
                            if (picked != null) {
                              setState(() {
                                fechaSeleccionada = picked;
                              });
                            }
                          },
                          child: AbsorbPointer(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Fecha',
                                filled: true,
                                fillColor: Colors.white70,
                                suffixIcon: const Icon(Icons.calendar_today),
                              ),
                              validator:
                                  (_) =>
                                      fechaSeleccionada == null
                                          ? 'Campo requerido'
                                          : null,
                              controller: TextEditingController(
                                text:
                                    fechaSeleccionada == null
                                        ? ''
                                        : '${fechaSeleccionada!.day.toString().padLeft(2, '0')}/${fechaSeleccionada!.month.toString().padLeft(2, '0')}/${fechaSeleccionada!.year}',
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () async {
                            final now = TimeOfDay.now();
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: now,
                              builder: (context, child) {
                                return Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme: ColorScheme.light(
                                      primary: Colors.deepPurple,
                                    ),
                                  ),
                                  child: child!,
                                );
                              },
                            );
                            if (picked != null) {
                              // Si la fecha es hoy, no permitir horas pasadas
                              final hoy =
                                  fechaSeleccionada != null &&
                                  DateTime.now().day ==
                                      fechaSeleccionada!.day &&
                                  DateTime.now().month ==
                                      fechaSeleccionada!.month &&
                                  DateTime.now().year ==
                                      fechaSeleccionada!.year;
                              final ahora = TimeOfDay.now();
                              if (hoy &&
                                  (picked.hour < ahora.hour ||
                                      (picked.hour == ahora.hour &&
                                          picked.minute <= ahora.minute))) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'No puedes elegir una hora pasada.',
                                    ),
                                  ),
                                );
                              } else {
                                setState(() {
                                  horaSeleccionada = picked;
                                });
                              }
                            }
                          },
                          child: AbsorbPointer(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Hora',
                                filled: true,
                                fillColor: Colors.white70,
                                suffixIcon: const Icon(Icons.access_time),
                              ),
                              validator:
                                  (_) =>
                                      horaSeleccionada == null
                                          ? 'Campo requerido'
                                          : null,
                              controller: TextEditingController(
                                text:
                                    horaSeleccionada == null
                                        ? ''
                                        : horaSeleccionada!.format(context),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Motivo',
                            filled: true,
                            fillColor: Colors.white70,
                          ),
                          validator:
                              (value) =>
                                  value == null || value.isEmpty
                                      ? 'Campo requerido'
                                      : null,
                          onSaved: (value) => motivo = value ?? '',
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              await _controller.agregarCita(
                                CitaObstetricia(
                                  id: '',
                                  nombrePaciente: nombrePaciente,
                                  fecha:
                                      fechaSeleccionada == null
                                          ? ''
                                          : '${fechaSeleccionada!.day.toString().padLeft(2, '0')}/${fechaSeleccionada!.month.toString().padLeft(2, '0')}/${fechaSeleccionada!.year}',
                                  hora:
                                      horaSeleccionada == null
                                          ? ''
                                          : horaSeleccionada!.format(context),
                                  motivo: motivo,
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Cita agendada correctamente'),
                                ),
                              );
                              setState(() {
                                fechaSeleccionada = null;
                                horaSeleccionada = null;
                              });
                              _formKey.currentState!.reset();
                            }
                          },
                          child: const Text('Agendar Cita'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Citas Agendadas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  StreamBuilder<List<CitaObstetricia>>(
                    stream: _controller.obtenerCitas(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator();
                      }
                      final citas = snapshot.data ?? [];
                      if (citas.isEmpty) {
                        return const Text(
                          'No hay citas agendadas.',
                          style: TextStyle(color: Colors.white),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: citas.length,
                        itemBuilder: (context, index) {
                          final cita = citas[index];
                          return Card(
                            color: Colors.white.withOpacity(0.85),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              title: Text(cita.nombrePaciente),
                              subtitle: Text(
                                'Fecha: ${cita.fecha}\nHora: ${cita.hora}\nMotivo: ${cita.motivo}',
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () async {
                                  await _controller.eliminarCita(cita.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Cita eliminada'),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
