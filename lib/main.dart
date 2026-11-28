import 'package:flutter/material.dart';

import 'Screens/screen_datos_personales.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool modoOscuro = false;

  void cambiarTema(bool valor) {
    setState(() {
      modoOscuro = valor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persistencia de Datos',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
      themeMode: modoOscuro ? ThemeMode.dark : ThemeMode.light,
      home: ScreenDatosPersonales(onTemaChanged: cambiarTema),
    );
  }
}
