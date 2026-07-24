import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final txtNombre = TextEditingController();

  void mensaje(BuildContext context, String mensaje) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(title: Text("HI"));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulario Empleado", style: TextStyle(fontSize: 32)),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: txtNombre,
              decoration: InputDecoration(
                labelText: "Nombre",
                hintText: "Nombre(s) y apellido(s)",
                icon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  mensaje(context, "Hola ${txtNombre}");
                },
                child: Text("Saludar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
