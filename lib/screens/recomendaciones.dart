import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class RecomendacionesScreen extends StatefulWidget {
  const RecomendacionesScreen({super.key});

  @override
  State<RecomendacionesScreen> createState() => _RecomendacionesScreenState();
}

class _RecomendacionesScreenState extends State<RecomendacionesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recomendaciones"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, "/lista-recomendaciones"),
            icon: Icon(Icons.list_alt),
          ),
        ],
      ),
      body: Formulario(),
    );
  }
}

class Formulario extends StatelessWidget {
  const Formulario({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController id = TextEditingController();
    TextEditingController comentario = TextEditingController();
    TextEditingController libro = TextEditingController();
    TextEditingController genero = TextEditingController();

    return Center(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 16),
            TextField(
              controller: id,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "ID",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: comentario,
              decoration: InputDecoration(
                labelText: "Comentario",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: libro,
              decoration: InputDecoration(
                labelText: "Libro",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: genero,
              decoration: InputDecoration(
                labelText: "Genero",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 24),
            FilledButton(
              onPressed: () => guardar(
                context,
                id.text,
                comentario.text,
                libro.text,
                genero.text,
              ),
              child: Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> guardar(
  BuildContext context,
  String id,
  String comentario,
  String libro,
  String genero,
) async {
  try {
    DatabaseReference ref = FirebaseDatabase.instance.ref("libros/$id");

    await ref.set({"comentario": comentario, "libro": libro, "genero": genero});

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Exito"),
        content: Text("Recomendacion guardada"),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Aceptar"),
          ),
        ],
      ),
    );
  } catch (e) {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(title: Text("Error"), content: Text(e.toString())),
    );
  }
}
