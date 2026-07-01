import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
final TextEditingController _controller = TextEditingController();

bool cargando = false;

String nombre = "";
String genero = "";
double probabilidad = 0;

Future<void> consultarGenero() async {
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
"https://api.genderize.io/?name=$nombreIngresado",
);

final respuesta = await http.get(url);

if (respuesta.statusCode == 200) {
final datos = json.decode(respuesta.body);

if (datos["error"] == null) {
setState(() {
nombre = datos["name"] ?? "";
genero = datos["gender"] ?? "";
probabilidad = (datos["probability"] ?? 0).toDouble();
cargando = false;
});
return;
}
}
} catch (_) {}

List<String> hombres = [
"carlos",
"pedro",
"juan",
"jose",
"manuel",
"luis",
"miguel",
"rafael",
"david",
"andres"
];

List<String> mujeres = [
"maria",
"ana",
"laura",
"carmen",
"sofia",
"lucia",
"camila",
"rosa",
"paula",
"isabella"
];

if (hombres.contains(nombreIngresado)) {
nombre = nombreIngresado;
genero = "male";
probabilidad = 0.99;
} else if (mujeres.contains(nombreIngresado)) {
nombre = nombreIngresado;
genero = "female";
probabilidad = 0.99;
} else {
nombre = nombreIngresado;
genero = "";
probabilidad = 0;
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

String obtenerTextoGenero() {
if (genero == "male") return "Masculino";
if (genero == "female") return "Femenino";
return "No determinado";
}

String obtenerImagen() {
if (genero == "male") {
return "lib/assets/images/hombre.png";
}

if (genero == "female") {
return "lib/assets/images/mujer.png";
}

return "";
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xfff5f7fa),
    appBar: AppBar(
      title: const Text("Predicción de Género"),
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
                Icons.person_search,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              const Text(
                "Consultar Género",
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
                  onPressed: consultarGenero,
                  icon: const Icon(Icons.search),
                  label: const Text("Consultar"),
                ),
              ),

              const SizedBox(height: 25),

              if (cargando)
                const CircularProgressIndicator(),

              if (!cargando && nombre.isNotEmpty)
                Column(
                  children: [
                    if (obtenerImagen().isNotEmpty)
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
                      obtenerTextoGenero(),
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Probabilidad: ${(probabilidad * 100).toStringAsFixed(0)} %",
                      style: const TextStyle(
                        fontSize: 18,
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
