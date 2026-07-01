import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ListaLibrosScreen extends StatelessWidget {
  const ListaLibrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Lista de libros"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [ListaLibros()],
        ),
      ),
    );
  }
}

class ListaLibros extends StatelessWidget {
  const ListaLibros({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: lista(),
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
                  subtitle: Text(item["género"]),
                  leading: Container(
                    width: 80,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(item["detalles"]["imagen_portada"]),
                      ),
                    ),
                  ),
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(item["id"].toString()),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(item["autor"]["nombre"]),
                          Text(item["año"].toString()),
                          Text(item["descripción"]),
                        ],
                      ),
                    ),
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

Future<List> lista() async {
  final String url = "https://jritsqmet.github.io/web-api/libros.json";

  final respuesta = await http.get(Uri.parse(url));

  final data = jsonDecode(respuesta.body);

  return data["libros"];
}
