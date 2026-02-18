import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SubirArchivosScreen(),
    );
  }
}

class SubirArchivosScreen extends StatefulWidget {
  const SubirArchivosScreen({super.key});

  @override
  State<SubirArchivosScreen> createState() => _SubirArchivosScreenState();
}

class _SubirArchivosScreenState extends State<SubirArchivosScreen> {

  int cantidad = 1;
  String? tipoArchivo;
  String? metodoPago;
  String? metodoEntrega;

  final Color moradoSuave = Colors.deepPurple;
  final Color moradoClaro = Colors.deepPurpleAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 💜 Fondo azul con toque morado
      backgroundColor: const Color(0xFFF3F0FF),

      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              "https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/logo.jpg",
              height: 40,
            ),
            const SizedBox(width: 8),
            const Text(
              "Papelería Cometa Alvarado",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 10),

            // 💜 TITULO EN MORADO
            Text(
              "IMPRESIONES",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: moradoSuave,
              ),
            ),

            const SizedBox(height: 20),

            // 📦 SUBIR ARCHIVOS
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: moradoSuave, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: moradoClaro,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.upload_file,
                      size: 50, color: moradoClaro),
                  const SizedBox(height: 10),
                  const Text(
                    "SUBIR ARCHIVOS",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Tipo de Archivo"),
            ),
            const SizedBox(height: 5),
            _dropdown(tipoArchivo, ["PDF", "Word", "Imagen"], (value) {
              setState(() {
                tipoArchivo = value;
              });
            }),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Cantidad"),
            ),
            const SizedBox(height: 5),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: moradoSuave),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove, color: moradoSuave),
                    onPressed: () {
                      if (cantidad > 1) {
                        setState(() {
                          cantidad--;
                        });
                      }
                    },
                  ),
                  Text(
                    cantidad.toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                  IconButton(
                    icon: Icon(Icons.add, color: moradoSuave),
                    onPressed: () {
                      setState(() {
                        cantidad++;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Seleccione Método de Pago"),
            ),
            const SizedBox(height: 5),
            _dropdown(metodoPago, ["Efectivo", "Tarjeta"], (value) {
              setState(() {
                metodoPago = value;
              });
            }),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Seleccione Método de Entrega"),
            ),
            const SizedBox(height: 5),
            _dropdown(metodoEntrega,
                ["Recoger en tienda", "Envío a domicilio"], (value) {
              setState(() {
                metodoEntrega = value;
              });
            }),

            const SizedBox(height: 30),

            // 💜 BOTÓN CON DEGRADADO AZUL → MORADO
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade900,
                    moradoSuave,
                  ],
                ),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "CONTINUAR",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdown(String? value, List<String> items,
      Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.deepPurple),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: const Text("Seleccionar"),
          isExpanded: true,
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}