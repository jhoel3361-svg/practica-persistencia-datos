
import 'package:flutter/material.dart';
import '../Controllers/DatosPersonalesController.dart';

class ScreenDatosPersonales extends StatefulWidget {
  final Function(bool) onTemaChanged;

  const ScreenDatosPersonales({
    super.key,
    required this.onTemaChanged,
  });

  @override
  State<ScreenDatosPersonales> createState() =>
      _ScreenDatosPersonalesState();
}

class _ScreenDatosPersonalesState
    extends State<ScreenDatosPersonales> {

  final controller = DatosPersonalesController();

  final nombreController = TextEditingController();
  final edadController = TextEditingController();

  final List<String> carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  String? carreraSeleccionada;
  bool modoOscuro = false;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    final datos = await controller.obtenerDatos();
    final tema = await controller.obtenerTema();

    if (!mounted) return;

    setState(() {
      nombreController.text = datos['nombre']!;
      edadController.text = datos['edad']!;
      carreraSeleccionada = datos['carrera']!.isEmpty
          ? null
          : datos['carrera'];
      modoOscuro = tema;
    });

    widget.onTemaChanged(tema);
  }

  Future<void> guardarDatos() async {
    if (nombreController.text.trim().isEmpty ||
        edadController.text.trim().isEmpty ||
        carreraSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );
      return;
    }

    final edad = int.tryParse(edadController.text.trim());

    if (edad == null || edad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese una edad válida'),
        ),
      );
      return;
    }

    await controller.guardarDatos(
      nombreController.text.trim(),
      edadController.text.trim(),
      carreraSeleccionada!,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos guardados correctamente'),
      ),
    );
  }

  Future<void> eliminarDatos() async {
    await controller.eliminarDatos();

    if (!mounted) return;

    setState(() {
      nombreController.clear();
      edadController.clear();
      carreraSeleccionada = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos eliminados correctamente'),
      ),
    );
  }

  Future<void> cambiarModoOscuro(bool valor) async {
    setState(() {
      modoOscuro = valor;
    });

    await controller.guardarTema(valor);
    widget.onTemaChanged(valor);
  }

  @override
  void dispose() {
    nombreController.dispose();
    edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos Personales'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const Icon(
              Icons.person,
              size: 80,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              'Registro del Estudiante',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: carreraSeleccionada,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Carrera profesional',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
              items: carreras.map((carrera) {
                return DropdownMenuItem(
                  value: carrera,
                  child: Text(
                    carrera,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  carreraSeleccionada = valor;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: guardarDatos,
              icon: const Icon(Icons.save),
              label: const Text('Guardar datos'),
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: eliminarDatos,
              icon: const Icon(Icons.delete),
              label: const Text('Eliminar datos'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            SwitchListTile(
              title: const Text('Modo oscuro'),
              secondary: const Icon(Icons.dark_mode),
              value: modoOscuro,
              onChanged: cambiarModoOscuro,
            ),
          ],
        ),
      ),
    );
  }
}
