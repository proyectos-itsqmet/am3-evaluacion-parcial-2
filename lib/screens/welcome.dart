import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/login"),
              child: Text("Iniciar sesion"),
            ),
            SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/registro"),
              child: Text("Registrarse"),
            ),
            SizedBox(height: 48),
            Text(
              "Informacion del desarrollador",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            Text("Nombre: Araque Gerardo"),
            Text("Usuario: GerardGekyo"),
          ],
        ),
      ),
    );
  }
}
