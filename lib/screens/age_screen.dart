import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
final TextEditingController _controller = TextEditingController();

bool cargando = false;

String nombre = "";
int edad = 0;
String categoria = "";

Future<void> consultarEdad() async {
if (_controller.text.trim().isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Escriba un nombre."),
),
);
return;
}

setState(() {
cargando = true;
});

String nombreIngresado = _controller.text.trim().toLowerCase();

try {
final url = Uri.parse(
"https://api.agify.io/?name=$nombreIngresado",
);

final respuesta = await http.get(url);

if (respuesta.statusCode == 200) {
final datos = json.decode(respuesta.body);

if (datos["error"] == null) {
nombre = datos["name"] ?? "";
edad = datos["age"] ?? 0;

if (edad <= 17) {
categoria = "Joven";
} else if (edad <= 59) {
categoria = "Adulto";
} else {
categoria = "Anciano";
}

setState(() {
cargando = false;
});

return;
}
}
} catch (_) {}

final Map<String, int> edades = {
"juan": 16,
"pedro": 45,
"carlos": 35,
"jose": 60,
"manuel": 72,
"luis": 28,
"miguel": 40,
"rafael": 67,
"andres": 18,
"david": 25,
"maria": 22,
"ana": 19,
"laura": 31,
"carmen": 65,
"sofia": 17,
"lucia": 20,
"camila": 15,
"rosa": 70,
"paula": 29,
"isabella": 14,
};

nombre = nombreIngresado;

edad = edades[nombreIngresado] ?? 30;

if (edad <= 17) {
categoria = "Joven";
} else if (edad <= 59) {
categoria = "Adulto";
} else {
categoria = "Anciano";
}

setState(() {
cargando = false;
});

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
"La API alcanzó su límite. Se utilizaron datos de respaldo.",
),
),
);
}

String obtenerImagen() {
if (categoria == "Joven") {
return "lib/assets/images/joven.png";
}

if (categoria == "Adulto") {
return "lib/assets/images/adulto.png";
}

return "lib/assets/images/anciano.png";
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xfff5f7fa),
    appBar: AppBar(
      title: const Text("Predicción de Edad"),
      centerTitle: true,
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                Icons.cake,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              const Text(
                "Consultar Edad",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: consultarEdad,
                  icon: const Icon(Icons.search),
                  label: const Text("Consultar"),
                ),
              ),

              const SizedBox(height: 25),

              if (cargando)
                const CircularProgressIndicator(),

              if (!cargando && categoria.isNotEmpty)
                Column(
                  children: [
                    Image.asset(
                      obtenerImagen(),
                      height: 220,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      nombre.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Edad estimada: $edad años",
                      style: const TextStyle(
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      categoria,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Volver al Menú"),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
}