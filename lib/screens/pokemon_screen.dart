import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  final TextEditingController _controller = TextEditingController();

  final AudioPlayer player = AudioPlayer();

  bool cargando = false;

  String nombre = "";
  String imagen = "";
  int experiencia = 0;
  List habilidades = [];
  String sonido = "";

  Future<void> buscarPokemon() async {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Escriba el nombre de un Pokémon."),
        ),
      );
      return;
    }

    setState(() {
      cargando = true;
    });

    final url = Uri.parse(
      "https://pokeapi.co/api/v2/pokemon/${_controller.text.trim().toLowerCase()}",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = json.decode(respuesta.body);

      setState(() {
        nombre = datos["name"];

        imagen =
        datos["sprites"]["other"]["official-artwork"]["front_default"];

        experiencia = datos["base_experience"];

        habilidades = datos["abilities"];

        sonido =
        "https://play.pokemonshowdown.com/audio/cries/$nombre.mp3";

        cargando = false;
      });
    } else {
      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pokémon no encontrado."),
        ),
      );
    }
  }

  Future<void> reproducirSonido() async {
    if (sonido.isNotEmpty) {
      await player.play(UrlSource(sonido));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        title: const Text("Pokémon"),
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
                  Icons.catching_pokemon,
                  size: 80,
                  color: Colors.orange,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Buscar Pokémon",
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
                    border: OutlineInputBorder(),
                    labelText: "Nombre del Pokémon",
                    prefixIcon: Icon(Icons.search),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: buscarPokemon,
                    icon: const Icon(Icons.search),
                    label: const Text("Consultar"),
                  ),
                ),

                const SizedBox(height: 20),

                if (cargando)
                  const CircularProgressIndicator(),

                if (!cargando && nombre.isNotEmpty)
                  Column(
                    children: [
                      Image.network(
                        imagen,
                        height: 220,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        nombre.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Experiencia Base: $experiencia",
                        style: const TextStyle(fontSize: 20),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Habilidades",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...habilidades.map(
                            (h) => Text(
                          h["ability"]["name"],
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: reproducirSonido,
                        icon: const Icon(Icons.volume_up),
                        label: const Text("Escuchar sonido"),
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