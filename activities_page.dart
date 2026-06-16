import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ActivitiesPage extends StatelessWidget {
  const ActivitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> activities = [
      {
        'title': 'Break de movimiento de 5 minutos',
        'desc':
            'Un mini-descanso activo en el que los estudiantes se levantan y hacen movimientos sencillos (saltos, estiramientos, brazos) durante 5 minutos. Ideal para usar cuando la energía decae o antes de cambiar de tema.',
        'video': 'https://www.youtube.com/watch?v=t4bzu1qFwtM',
        'img': 'https://img.youtube.com/vi/t4bzu1qFwtM/hqdefault.jpg',
      },
      {
        'title': 'Juegos de Educación Física en el aula',
        'desc':
            'Juegos que se pueden realizar incluso dentro del aula sin mucho equipamiento (por ejemplo lanzamientos de papel, estiramientos, movimientos de coordinación). Perfecto para romper la rutina y activar al grupo.',
        'video': 'https://youtu.be/0WBHmNHq-Rc',
        'img': 'https://img.youtube.com/vi/0WBHmNHq-Rc/hqdefault.jpg',
      },
      {
        'title': 'Yoga en el aula',
        'desc':
            'Una sesión breve de yoga adaptada al aula: poses simples de pie, de rodillas, estiramientos. Ayuda a relajar, mejorar la atención y recuperar el foco antes o después de una actividad académica.',
        'video': 'https://www.youtube.com/watch?v=ZeXuf7sOpzA',
        'img': 'https://img.youtube.com/vi/ZeXuf7sOpzA/hqdefault.jpg',
      },
      {
        'title': 'Canción-baile “Move Your Body!"',
        'desc':
            'Una canción con coreografía sencilla para que los estudiantes bailen y se muevan al ritmo. Buena para energizar al grupo, hacer un cambio de ánimo o como cierre dinámico de la clase.',
        'video': 'https://www.youtube.com/watch?v=-y5yuLuw7KQ',
        'img': 'https://img.youtube.com/vi/-y5yuLuw7KQ/hqdefault.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Botón de regresar
              Padding(
                padding: const EdgeInsets.only(left: 4, top: 4, bottom: 8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(
                    children: [
                      Icon(Icons.arrow_back, color: Colors.blue),
                      SizedBox(width: 4),
                      Text(
                        "Regresar",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// 🔹 Lista de actividades
              Column(
                children: activities.map((activity) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      /// ⭐ IMAGEN ONLINE AQUÍ
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          activity['img']!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),

                      title: Text(
                        activity['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Text(
                        activity['desc']!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.blue,
                      ),
                      onTap: () {
                        _showVideoPopup(
                          context,
                          activity['title']!,
                          activity['video']!,
                        );
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),

      /// 🔹 Barra inferior
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,
        iconSize: 26,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: 3,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Docente",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: "Tutoriales",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: "Recursos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: "Actividades",
          ),
        ],
      ),
    );
  }

  /// 🔹 Pop-up con video
  void _showVideoPopup(BuildContext context, String title, String videoUrl) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.all(16),
          child: _VideoPlayerDialog(title: title, videoUrl: videoUrl),
        );
      },
    );
  }
}

/// ===============================================================
/// 🔥 Widget UNIVERSAL reproductor: soporta YouTube + MP4
/// ===============================================================
class _VideoPlayerDialog extends StatefulWidget {
  final String title;
  final String videoUrl;

  const _VideoPlayerDialog({required this.title, required this.videoUrl});

  @override
  State<_VideoPlayerDialog> createState() => _VideoPlayerDialogState();
}

class _VideoPlayerDialogState extends State<_VideoPlayerDialog> {
  YoutubePlayerController? _ytController;
  VideoPlayerController? _mp4Controller;
  bool isYoutube = false;
  bool initialized = false;

  @override
  void initState() {
    super.initState();

    /// Detectar si es video de YouTube
    isYoutube = YoutubePlayer.convertUrlToId(widget.videoUrl) != null;

    if (isYoutube) {
      final id = YoutubePlayer.convertUrlToId(widget.videoUrl)!;

      _ytController = YoutubePlayerController(
        initialVideoId: id,
        flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
      );

      initialized = true;
    } else {
      _mp4Controller =
          VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
            ..initialize().then((_) {
              setState(() {
                initialized = true;
              });
              _mp4Controller!.play();
            });
    }
  }

  @override
  void dispose() {
    _ytController?.pause();
    _ytController?.dispose();
    _mp4Controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 12),

          AspectRatio(
            aspectRatio: 16 / 9,
            child: !initialized
                ? const Center(child: CircularProgressIndicator())
                : isYoutube
                ? YoutubePlayer(
                    controller: _ytController!,
                    showVideoProgressIndicator: true,
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: VideoPlayer(_mp4Controller!),
                  ),
          ),

          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, color: Colors.white),
            label: const Text("Cerrar"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
