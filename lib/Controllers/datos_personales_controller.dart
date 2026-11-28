import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController {
  Future<void> guardarDatos({
    required String nombre,
    required String edad,
    required String carrera,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nombre', nombre);
    await prefs.setString('edad', edad);
    await prefs.setString('carrera', carrera);
  }

  Future<Map<String, String>> obtenerDatos() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'nombre': prefs.getString('nombre') ?? '',
      'edad': prefs.getString('edad') ?? '',
      'carrera': prefs.getString('carrera') ?? '',
    };
  }

  Future<void> eliminarDatos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('nombre');
    await prefs.remove('edad');
    await prefs.remove('carrera');
  }

  Future<void> guardarTema(bool oscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('modoOscuro', oscuro);
  }

  Future<bool> obtenerTema() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('modoOscuro') ?? false;
  }
}
