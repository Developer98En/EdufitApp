import 'dart:async';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TeacherPage extends StatefulWidget {
  const TeacherPage({super.key});

  @override
  State<TeacherPage> createState() => _TeacherPageState();
}

class _TeacherPageState extends State<TeacherPage>
    with TickerProviderStateMixin {
  int _currentVideo = 0;
  int _currentExercise = 0;

  final PageController _videoController = PageController();
  final PageController _exerciseController = PageController();

  Timer? _exerciseTimer;
  late AnimationController _iconAnimationController;

  // ===== LISTA DE VIDEOS DE YOUTUBE =====
  final List<String> _videoIds = ["AE7K4jQNfx0", "pIW2Vrbrm44", "BueEej-5Cew"];

  late List<YoutubePlayerController> _ytControllers;

  final List<Map<String, String>> _tips = [
    {
      'title': '1. ¿Cómo prepararte?',
      'text':
          'Realizar una planificación sencilla basada en el conocimiento básico del currículo de educación física, adaptando las actividades según las necesidades del grupo.',
    },
    {
      'title': '2. ¿Qué calentamientos debo hacer?',
      'text':
          'Incluye movilidad articular, movimientos aeróbicos suaves y estiramientos dinámicos. Hazlo simple y progresivo.',
    },
    {
      'title': '3. ¿Qué estiramientos debo realizar?',
      'text':
          'Realiza estiramientos básicos para cuádriceps, isquiotibiales, pantorrillas, espalda y hombros, manteniendo 15–30 segundos.',
    },
  ];

  // ===== EJERCICIOS DE CALENTAMIENTO PARA EL DOCENTE =====
  final List<Map<String, dynamic>> _exercises = [
    {
      'title': 'Movilidad articular',
      'desc':
          'Círculos con cuello, hombros, codos y muñecas para activar articulaciones.',
      'icon': Icons.accessibility_new,
    },
    {
      'title': 'Saltos suaves',
      'desc':
          'Salta suavemente en el lugar para activar circulación y piernas.',
      'icon': Icons.directions_run,
    },
    {
      'title': 'Estiramiento dinámico',
      'desc':
          'Estira piernas, espalda y brazos de forma dinámica, sin rebotes bruscos.',
      'icon': Icons.self_improvement,
    },
    {
      'title': 'Cardio ligero',
      'desc': 'Camina en el lugar o haz jogging suave durante 2-3 minutos.',
      'icon': Icons.fitness_center,
    },
  ];

  @override
  void initState() {
    super.initState();

    _ytControllers = _videoIds.map((id) {
      return YoutubePlayerController(
        initialVideoId: id,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );
    }).toList();

    _iconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
      lowerBound: 0.9,
      upperBound: 1.1,
    )..repeat(reverse: true);

    _startAutoSlideExercises();
  }

  @override
  void dispose() {
    for (var controller in _ytControllers) {
      controller.dispose();
    }
    _exerciseTimer?.cancel();
    _videoController.dispose();
    _exerciseController.dispose();
    _iconAnimationController.dispose();
    super.dispose();
  }

  void _startAutoSlideExercises() {
    _exerciseTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_exerciseController.hasClients) {
        setState(() {
          _currentExercise = (_currentExercise + 1) % _exercises.length;
        });
        _exerciseController.animateToPage(
          _currentExercise,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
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
              const SizedBox(height: 20),

              // ====== CARRUSEL DE VIDEOS ======
              SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _videoController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _ytControllers.length,
                  onPageChanged: (index) {
                    setState(() => _currentVideo = index);
                  },
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: YoutubePlayer(
                              controller: _ytControllers[index],
                              showVideoProgressIndicator: true,
                            ),
                          ),
                        ),
                        if (index > 0)
                          Positioned(
                            left: 10,
                            top: 80,
                            child: CircleAvatar(
                              backgroundColor: Colors.white70,
                              child: IconButton(
                                icon: const Icon(Icons.chevron_left, size: 26),
                                onPressed: () {
                                  _videoController.previousPage(
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  );
                                },
                              ),
                            ),
                          ),
                        if (index < _videoIds.length - 1)
                          Positioned(
                            right: 10,
                            top: 80,
                            child: CircleAvatar(
                              backgroundColor: Colors.white70,
                              child: IconButton(
                                icon: const Icon(Icons.chevron_right, size: 26),
                                onPressed: () {
                                  _videoController.nextPage(
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  );
                                },
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _ytControllers.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentVideo == index
                          ? Colors.blue
                          : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              // ====== TIPS ======
              Column(
                children: _tips.map((tip) {
                  return Container(
                    width: MediaQuery.of(context).size.width * 0.92,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tip['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tip['text']!,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),
              // ====== CARRUSEL DE EJERCICIOS PARA DOCENTE CON ANIMACIÓN ======
              SizedBox(
                height: 180,
                child: PageView.builder(
                  controller: _exerciseController,
                  itemCount: _exercises.length,
                  onPageChanged: (index) {
                    setState(() => _currentExercise = index);
                  },
                  itemBuilder: (context, index) {
                    final exercise = _exercises[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          AnimatedBuilder(
                            animation: _iconAnimationController,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _currentExercise == index
                                    ? _iconAnimationController.value
                                    : 1.0,
                                child: child,
                              );
                            },
                            child: CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.blue.shade200,
                              child: Icon(
                                exercise['icon'],
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  exercise['title']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  exercise['desc']!,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _exercises.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentExercise == index
                          ? Colors.blue
                          : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // ====== MENÚ INFERIOR ======
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,
        currentIndex: 0,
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
