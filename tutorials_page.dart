import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TutorialsPage extends StatelessWidget {
  const TutorialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> tutorials = [
      {
        'title': 'Tutorial 1 - Actividad física y salud',
        'desc':
            'Se trazan dos líneas paralelas en el suelo para delimitar el campo. Los jugadores se ubican detrás de una de ellas junto al docente, quien impulsa la pelota rodando hacia la línea opuesta. Al iniciar, los participantes corren intentando llegar a la meta antes que el balón. Ganan quienes lo logran. Es una actividad ideal para el calentamiento.',
        'video': 'https://youtu.be/n3LxowUXoMc',
      },
      {
        'title': 'Tutorial 2 - Actividad física y salud',
        'desc':
            'Los equipos se forman en una línea. Los dos primeros corren tomados de la mano hasta el otro extremo; uno se queda allí y el otro regresa para buscar al siguiente compañero. Este proceso se repite, alternando siempre quién regresa, hasta trasladar a todos los jugadores al lado opuesto. Gana el equipo que logre mover a todos sus integrantes primero.',
        'video': 'https://youtu.be/Rqlv75Ha6U8',
      },
      {
        'title': 'Tutorial 3 - Actividad física y salud',
        'desc':
            'Los estudiantes deben desplazarse de un punto a otro usando un movimiento distinto al de sus compañeros, empleando creatividad para realizar siempre una forma nueva de correr o caminar.',
        'video': 'https://youtu.be/O-phFb49lfo',
      },
      {
        'title': 'Tutorial 4 - Actividad física y salud',
        'desc':
            'Los estudiantes forman una hilera con las piernas abiertas para crear un túnel. El último lanza una pelota por el túnel hasta el primero, quien la toma y corre al final de la fila para repetir el proceso. El juego acaba cuando el alumno inicial regresa a su posición original, y gana el grupo que complete el ciclo primero.',
        'video': 'https://youtu.be/yl05IegSl-0',
      },
      {
        'title': 'Tutorial 5 - CUERPO PERCEPCIÓN Y MOTRICIDAD',
        'desc':
            'Los niños forman un círculo y, por turnos, mencionan una parte del cuerpo que todos deben tocar rápidamente. En rondas posteriores, deben tocar varias partes en el orden indicado, aumentando la dificultad y fortaleciendo la identificación corporal, la memoria secuencial y la coordinación.',
        'video': 'https://youtu.be/J1vp5PTnusE',
      },
      {
        'title': 'Tutorial 6 - CUERPO PERCEPCIÓN Y MOTRICIDAD',
        'desc':
            'En parejas o grupos, un niño realiza movimientos lentos mientras el otro lo imita como si fuera su reflejo, nombrando en voz alta las partes del cuerpo que mueve. Luego se añaden objetos para replicar los mismos gestos, estimulando la coordinación, la atención y la comunicación entre los participantes.',
        'video': 'https://youtu.be/j9urAEACwAU',
      },
      {
        'title': 'Tutorial 7 - CUERPO PERCEPCIÓN Y MOTRICIDAD',
        'desc':
            'Los niños bailan libremente mientras suena música. Cuando la música se detiene y el maestro nombra una parte del cuerpo, deben tocarla rápidamente antes de que la música continúe. La actividad mezcla movimiento, atención y rapidez de reacción, fortaleciendo la coordinación y el reconocimiento corporal.',
        'video': 'https://youtu.be/jnSMK924WJ4',
      },
      {
        'title': 'Tutorial 8 - Expresión comunicación corporal',
        'desc':
            'El docente arma un circuito con diversos obstáculos como conos, cuerdas y aros. Los niños deben completar el recorrido saltando, gateando y rodeando los elementos en el menor tiempo posible. Gana el equipo cuyos integrantes terminen el circuito primero.',
        'video': 'https://youtu.be/sjRLHJZdHN0',
      },
      {
        'title': 'Tutorial 9 - Expresión comunicación corporal',
        'desc':
            'En la “Mímica de profesiones”, un niño representa una profesión solo con gestos y movimientos, mientras los demás intentan adivinarla. La actividad promueve la comunicación no verbal, la creatividad y el trabajo en equipo, a la vez que permite conocer distintas ocupaciones.',
        'video': 'https://youtu.be/lyfPpY7VNo4',
      },
      {
        'title': 'Tutorial 10 - Expresión comunicación corporal',
        'desc':
            'En el “Cuento corporal”, el docente narra una historia que los niños representan solo con movimientos. La actividad favorece la expresión corporal, la imaginación y la comprensión auditiva al combinar lenguaje y acción.',
        'video': 'https://youtu.be/6NNxmAI7I4U',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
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
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: tutorials.length,
                itemBuilder: (context, index) {
                  final tutorial = tutorials[index];
                  final videoId = YoutubePlayer.convertUrlToId(
                    tutorial['video']!,
                  )!;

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
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "https://img.youtube.com/vi/$videoId/0.jpg",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        tutorial['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Text(
                        tutorial['desc']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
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
                        showDialog(
                          context: context,
                          builder: (context) => YoutubePopup(
                            url: tutorial['video']!,
                            title: tutorial['title']!,
                            desc: tutorial['desc']!,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,
        iconSize: 26,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: 1,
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
}

class YoutubePopup extends StatefulWidget {
  final String url;
  final String title;
  final String desc;

  const YoutubePopup({
    super.key,
    required this.url,
    required this.title,
    required this.desc,
  });

  @override
  State<YoutubePopup> createState() => _YoutubePopupState();
}

class _YoutubePopupState extends State<YoutubePopup> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.url) ?? '';
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(autoPlay: true),
    );
  }

  @override
  void dispose() {
    _controller.pause();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      contentPadding: const EdgeInsets.all(16),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                progressIndicatorColor: Colors.blue,
              ),
              const SizedBox(height: 16),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.desc,
                style: const TextStyle(fontSize: 15, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cerrar", style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }
}
