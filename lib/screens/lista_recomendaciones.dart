import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ListaRecomendacionesScreen extends StatelessWidget {
  const ListaRecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista recomendaciones")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [ListaRecomendaciones()],
        ),
      ),
    );
  }
}

class ListaRecomendaciones extends StatelessWidget {
  const ListaRecomendaciones({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: leer(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasData) {
          final data = snapshot.data;

          return Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final item = data[index];

                return ListTile(
                  title: Text(item["id"]),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(item["libro"]), Text(item["genero"])],
                  ),
                );
              },
              itemCount: data!.length,
              separatorBuilder: (context, index) => SizedBox(height: 16),
            ),
          );
        } else {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text("No se encontraron datos")],
          );
        }
      },
    );
  }
}

Future<List<dynamic>> leer() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('/libros').get();

  if (snapshot.exists) {
    return snapshot.children.map((child) {
      final data = Map.from(child.value as Map);

      print(data);

      return {
        'id': child.key,
        'comentario': data['comentario'],
        'genero': data['genero'],
        'libro': data['libro'],
      };
    }).toList();
  } else {
    return [];
  }
}
