import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool cargando = true;

  double temperatura = 0;
  double viento = 0;

  @override
  void initState() {
    super.initState();
    obtenerClima();
  }

  Future<void> obtenerClima() async {
    final url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = json.decode(respuesta.body);

      setState(() {
        temperatura =
            (datos["current_weather"]["temperature"] as num).toDouble();

        viento =
            (datos["current_weather"]["windspeed"] as num).toDouble();

        cargando = false;
      });
    } else {
      setState(() {
        cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        title: const Text("Clima RD"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: cargando
            ? const CircularProgressIndicator()
            : Card(
          elevation: 8,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wb_sunny,
                  size: 90,
                  color: Colors.orange,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Santo Domingo, RD",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "🌡 Temperatura: $temperatura °C",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  "💨 Viento: $viento km/h",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 30),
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