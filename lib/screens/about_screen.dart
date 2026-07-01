import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> abrirLinkedIn() async {
    final Uri url = Uri.parse(
      "https://www.linkedin.com/in/dailyn-castro-83388b30b/",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        title: const Text("Acerca de mí"),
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
                CircleAvatar(
                  radius: 80,
                  backgroundImage:
                  AssetImage("lib/assets/images/perfil.png"),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Dailyn Castro Valdez",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 15),

                const ListTile(
                  leading: Icon(Icons.badge),
                  title: Text("Matrícula"),
                  subtitle: Text("20241343"),
                ),

                const ListTile(
                  leading: Icon(Icons.school),
                  title: Text("Institución"),
                  subtitle: Text(
                    "Instituto Tecnológico de Las Américas (ITLA)",
                  ),
                ),

                const ListTile(
                  leading: Icon(Icons.book),
                  title: Text("Asignatura"),
                  subtitle: Text("Desarrollo de Aplicaciones Móviles"),
                ),

                const ListTile(
                  leading: Icon(Icons.cake),
                  title: Text("Edad"),
                  subtitle: Text("20 años"),
                ),

                const ListTile(
                  leading: Icon(Icons.computer),
                  title: Text("Meta Profesional"),
                  subtitle: Text(
                    "Convertirme en Full Stack Developer y desarrollar soluciones tecnológicas innovadoras.",
                  ),
                ),

                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text("Correo"),
                  subtitle: Text("dailyndailyn10@gmail.com"),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: abrirLinkedIn,
                    icon: const Icon(Icons.link),
                    label: const Text("Ver mi LinkedIn"),
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Volver al Menú"),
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