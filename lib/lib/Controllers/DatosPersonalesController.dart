
import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController {
  static const String claveNombre = 'nombre';
  static const String claveEdad = 'edad';
  static const String claveCarrera = 'carrera';
  static const String claveTema = 'modoOscuro';

  // Guardar datos personales
  Future<void> guardarDatos(
    String nombre,
    String edad,
    String carrera,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(claveNombre, nombre);
    await prefs.setString(claveEdad, edad);
    await prefs.setString(claveCarrera, carrera);
  }

  // Recuperar datos personales
  Future<Map<String, String>> obtenerDatos() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'nombre': prefs.getString(claveNombre) ?? '',
      'edad': prefs.getString(claveEdad) ?? '',
      'carrera': prefs.getString(claveCarrera) ?? '',
    };
  }

  // Eliminar datos personales
  Future<void> eliminarDatos() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(claveNombre);
    await prefs.remove(claveEdad);
    await prefs.remove(claveCarrera);
  }

  // Guardar preferencia del tema
  Future<void> guardarTema(bool oscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(claveTema, oscuro);
  }

  // Recuperar preferencia del tema
  Future<bool> obtenerTema() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(claveTema) ?? false;
  }
}
