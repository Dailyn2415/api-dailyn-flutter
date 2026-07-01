import 'package:flutter/material.dart';
import 'tools_screen.dart';
import 'gender_screen.dart';
import 'age_screen.dart';
import 'universities_screen.dart';
import 'weather_screen.dart';
import 'pokemon_screen.dart';
import 'wordpress_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> opciones = const [
    {
      "titulo": "Caja de Herramientas",
      "icono": Icons.build,
    },
    {
      "titulo": "Predicción de Género",
      "icono": Icons.person,
    },
    {
      "titulo": "Predicción de Edad",
      "icono": Icons.cake,
    },
    {
      "titulo": "Universidades",
      "icono": Icons.school,
    },
    {
      "titulo": "Clima RD",
      "icono": Icons.cloud,
    },
    {
      "titulo": "Pokémon",
      "icono": Icons.catching_pokemon,
    },
    {
      "titulo": "Noticias WordPress",
      "icono": Icons.article,
    },
    {
      "titulo": "Acerca de mí",
      "icono": Icons.info,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API DAILYN"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: opciones.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: Icon(
                opciones[index]["icono"],
                color: Colors.blue,
              ),
              title: Text(
                opciones[index]["titulo"],
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                switch (index) {
                  case 0:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ToolsScreen(),
                      ),
                    );
                    break;

                  case 1:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GenderScreen(),
                      ),
                    );
                    break;

                  case 2:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AgeScreen(),
                      ),
                    );
                    break;

                  case 3:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UniversitiesScreen(),
                      ),
                    );
                    break;

                  case 4:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WeatherScreen(),
                      ),
                    );
                    break;

                  case 5:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PokemonScreen(),
                      ),
                    );
                    break;

                  case 6:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WordPressScreen(),
                      ),
                    );
                    break;

                  case 7:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AboutScreen(),
                      ),
                    );
                    break;
                }
              },
            ),
          );
        },
      ),
    );
  }
}