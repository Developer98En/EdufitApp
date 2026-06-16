import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'FirstGradePage.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  late YoutubePlayerController _ytController;

  @override
  void initState() {
    super.initState();

    _ytController = YoutubePlayerController(
      initialVideoId: "ZxZwjhnIi7A", // ID del YouTube Short
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        loop: false,
      ),
    );
  }

  @override
  void dispose() {
    _ytController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blue[100],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blueAccent),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "EducaFit",
          style: TextStyle(color: Colors.blueAccent),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/img/Imagen1_pc3.png'),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.person, color: Colors.blue),
                    SizedBox(width: 8),
                    Text("Te damos la bienvenida"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ▶️ VIDEO DE YOUTUBE
              YoutubePlayer(
                controller: _ytController,
                showVideoProgressIndicator: true,
                progressIndicatorColor: Colors.blueAccent,
                progressColors: const ProgressBarColors(
                  playedColor: Colors.blueAccent,
                  handleColor: Colors.blue,
                ),
              ),

              const SizedBox(height: 30),

              // --- TARJETAS DE NIVELES ---
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    _buildGradeButton(
                      context,
                      color: Colors.blue[50]!,
                      icon: Icons.school_outlined,
                      title: "Primer Nivel Grado 1° - 3°",
                      description:
                          "Actividades para estudiantes de primer nivel.",
                      destination: const FirstGradePage(),
                    ),
                    const SizedBox(height: 10),
                    _buildGradeButton(
                      context,
                      color: Colors.green[50]!,
                      icon: Icons.emoji_events_outlined,
                      title: "Segundo Nivel Grado 4° - 5°",
                      description:
                          "Actividades para estudiantes de segundo nivel. (Próximamente)",
                      destination: const PlaceholderPage(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "“EducaFit: tu guía práctica y pedagógica para enseñar educación física de forma sencilla, motivadora y eficaz en cualquier nivel escolar.”",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- TARJETA REUTILIZABLE ---
  Widget _buildGradeButton(
    BuildContext context, {
    required Color color,
    required IconData icon,
    required String title,
    required String description,
    required Widget destination,
  }) {
    return InkWell(
      onTap: () {
        _ytController.pause();
        Navigator.push(context, MaterialPageRoute(builder: (_) => destination));
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grado 2°"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          "Contenido del Grado 2° próximamente...",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
