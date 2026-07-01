import 'package:am3_evaluacion_parcial_2/screens/lista_libros.dart';
import 'package:am3_evaluacion_parcial_2/screens/recomendaciones.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int indice = 0;
  List<Widget> paginas = [RecomendacionesScreen(), ListaLibrosScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        onTap: (value) => setState(() {
          indice = value;
        }),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: "Recomendaciones",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Libros"),
        ],
      ),
      body: paginas[indice],
    );
  }
}
