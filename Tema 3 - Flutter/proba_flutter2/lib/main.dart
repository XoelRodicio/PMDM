import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Fiestra1(),
    );
  }
}

class Contador extends StatefulWidget {
  final String titulo;
  final int numero;
  final Color fondo;
  final Color texto;
  final String boton;

  const Contador({
    required this.titulo,
    required this.numero,
    required this.fondo,
    required this.texto,
    required this.boton,
    super.key,
  });

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int _contador = 0;

  void incrementar() {
    setState(() {
      _contador += widget.numero;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.fondo,
      appBar: AppBar(
        backgroundColor: widget.fondo,
        title: Text(
          widget.titulo,
          style: TextStyle(color: widget.texto),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              "$_contador",
              style: TextStyle(fontSize: 20, color: widget.texto),
            ),
            ElevatedButton(
              onPressed: incrementar,
              child: Text(
                widget.titulo,
                style: TextStyle(color: widget.texto),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class Fiestra1 extends StatelessWidget {
  const Fiestra1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fiestra")),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Contador(
                    titulo: "Contador 1",
                    numero: 1,
                    fondo: Colors.black,
                    texto: Colors.red,
                    boton: "Sumar 1",
                  ),
                ),
                Expanded(
                  child: Contador(
                    titulo: "Contador 2",
                    numero: 2,
                    fondo: Colors.yellow,
                    texto: Colors.blue,
                    boton: "Sumar 2",
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Contador(
                    titulo: "Contador 3",
                    numero: 3,
                    fondo: Colors.green,
                    texto: Colors.yellow,
                    boton: "Sumar 3",
                  ),
                ),
                Expanded(
                  child: Contador(
                    titulo: "Contador 4",
                    numero: 4,
                    fondo: Colors.red,
                    texto: Colors.black,
                    boton: "Sumar 4",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
