import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Feira(),
    );
  }
}

class Feira extends StatelessWidget {
  const Feira({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const Informacion(),
                  ),
              );
            }, 
            icon: Icon(Icons.info_outline),
            tooltip: "Información"),
        title: Text("Feira de ciencia"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const Obradoiro(),
                ),
                );
            }, 
            icon: Icon(Icons.event),
            tooltip: "Obradoiros"),
          IconButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute(
                  builder: (context) => const Contadores(),
                  ),
                );
            },
            icon: Icon(Icons.calculate),
            tooltip: "Contadores"),
        ],
      ),
      body: Center(
        child: Text("Dámosche a benvida á Feira de ciencia!"),
      ),
    );
  }
}

class Informacion extends StatelessWidget {
  const Informacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        title: Text("Información"),
      ),
      body: Row(
        children: [
          Column(
            children: [
                  Icon(
                    Icons.science_outlined,
                    size: 40),
                ],
              ),
            Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Feira de ciencia", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8,),
              Text("Lugar: Isla de Epstein"),
              Text("Horario de 09.00 - 21:00"),
            ],
          )
          ],
        )      
      );
  }
}

class Obradoiro extends StatelessWidget {
  const Obradoiro({super.key});

  @override
  Widget build(BuildContext context) {

     final nomes = <String>['Robots en movemento', 'Química das cores', 'Unha ollada ao Sol', 'Enerxía do vento'];
     final horas = <String>['10:15', '11:00', '12:00', '13:00'];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        title: Text("Obradoiros"),
      ),
      body: ListView.builder(
        itemCount: nomes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(nomes[index]),
            subtitle: Text(horas[index])
          );
        },
      )
    );
  }
}

class Contadores extends StatelessWidget {
  const Contadores({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        title: Text("Contadores"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Column(
                children: [
                  Column(
                    children: [
                      Contador(
                        numero: 1,
                        fondo: const Color.fromARGB(255, 232, 245, 233), 
                        texto: Colors.green,
                        boton: "Sumar 1 visita",
                        altura: 100,
                        anchura: 200,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Column(
                    children: [
                      Contador(
                        numero: 2,
                        fondo: const Color.fromARGB(255, 227, 242, 253),
                        texto: Colors.blue,
                        boton: "Sumar 2 visitas",
                        altura: 110,
                        anchura: 220,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Column(
                    children: [
                      Contador(
                        numero: 5,
                        fondo: const Color.fromARGB(255, 243, 229, 245), 
                        texto: Colors.purple,
                        boton: "Sumar 5 visitas",
                        altura: 120,
                        anchura: 240,
                      ),
                    ],
                  ),
                ],

              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Contador extends StatefulWidget {
  final int numero;
  final Color texto;
  final Color fondo;
  final String boton;
  final double altura;
  final double anchura;

  const Contador({
    required this.numero,
    required this.texto,
    required this.fondo,
    required this.boton,
    required this.altura,
    required this.anchura,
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
    return Container(
      width: widget.anchura,
      height: widget.altura,
      color: widget.fondo,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "$_contador",
            style: TextStyle(
              fontSize: 28,
              color: widget.texto,
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
            onPressed: incrementar,
            child: Text(widget.boton),
          ),
        ],
      ),
    );
  }
}
