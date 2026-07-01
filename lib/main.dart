import 'package:am3_evaluacion_parcial_2/firebase_options.dart';
import 'package:am3_evaluacion_parcial_2/screens/home.dart';
import 'package:am3_evaluacion_parcial_2/screens/lista_libros.dart';
import 'package:am3_evaluacion_parcial_2/screens/lista_recomendaciones.dart';
import 'package:am3_evaluacion_parcial_2/screens/login.dart';
import 'package:am3_evaluacion_parcial_2/screens/recomendaciones.dart';
import 'package:am3_evaluacion_parcial_2/screens/registro.dart';
import 'package:am3_evaluacion_parcial_2/screens/welcome.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => WelcomeScreen(),
        "/login": (context) => LoginScreen(),
        "/registro": (context) => RegistroScreen(),
        "/home": (context) => HomeScreen(),
        "/recomendaciones": (context) => RecomendacionesScreen(),
        "/lista-recomendaciones": (context) => ListaRecomendacionesScreen(),
        "/lista-libro": (context) => ListaLibrosScreen(),
      },
    );
  }
}
