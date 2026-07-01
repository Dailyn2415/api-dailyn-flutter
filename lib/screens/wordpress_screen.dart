import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WordPressScreen extends StatefulWidget {
  const WordPressScreen({super.key});

  @override
  State<WordPressScreen> createState() => _WordPressScreenState();
}

class _WordPressScreenState extends State<WordPressScreen> {
  bool cargando = true;

  List noticias = [];

  @override
  void initState() {
    super.initState();
    obtenerNoticias();
  }

  Future<void> obtenerNoticias() async {
    final url = Uri.parse(
      "https://wordpress.org/news/wp-json/wp/v2/posts?_embed&per_page=10",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      setState(() {
        noticias = json.decode(respuesta.body);
        cargando = false;
      });
    } else {
      setState(() {
        cargando = false;
      });
    }
  }

  Future<void> abrir(String enlace) async {
    final uri = Uri.parse(enlace);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  String limpiarHtml(String texto) {
    return texto.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        title: const Text("Noticias WordPress"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: cargando
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: noticias.length,
              itemBuilder: (context, index) {
                final noticia = noticias[index];

                String imagen = "";

                try {
                  imagen = noticia["_embedded"]["wp:featuredmedia"][0]
                  ["source_url"];
                } catch (_) {}

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (imagen.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              imagen,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                        const SizedBox(height: 12),

                        Text(
                          limpiarHtml(
                            noticia["title"]["rendered"],
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          limpiarHtml(
                            noticia["excerpt"]["rendered"],
                          ),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              abrir(
                                noticia["link"],
                              );
                            },
                            child: const Text("Leer noticia"),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text("Volver al Menú"),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}