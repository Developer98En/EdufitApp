import 'dart:async';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import 'teacher_page.dart';
import 'tutorials_page.dart';
import 'resources_page.dart';
import 'activities_page.dart';

class FirstGradePage extends StatefulWidget {
  const FirstGradePage({super.key});

  @override
  State<FirstGradePage> createState() => _FirstGradePageState();
}

class _FirstGradePageState extends State<FirstGradePage> {
  int _selectedIndex = -1;
  final PageController _pageController = PageController();
  int _currentTipIndex = 0;
  Timer? _autoScrollTimer;

  // 👇 Controlador del video de YouTube
  late YoutubePlayerController _youtubeController;

  void _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
    });

    Widget nextPage;
    switch (index) {
      case 0:
        nextPage = const TeacherPage();
        break;
      case 1:
        nextPage = const TutorialsPage();
        break;
      case 2:
        nextPage = const ResourcesPage();
        break;
      case 3:
        nextPage = const ActivitiesPage();
        break;
      default:
        return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => nextPage),
    );

    if (mounted) {
      setState(() {
        _selectedIndex = -1;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    // 👇 Configura el video de YouTube
    _youtubeController = YoutubePlayerController(
      initialVideoId: "7f0K8IqzbDs", // 👈 Aquí pones el ID del video
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );

    // 👇 Auto scroll tips
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        int nextPage = _currentTipIndex + 1;
        if (nextPage >= 3) nextPage = 0;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );

        setState(() => _currentTipIndex = nextPage);
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    _youtubeController.dispose(); // 👈 Liberar el video
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tips = [
      {
        'title': 'Tip 1',
        'text': 'Explica y muestra cada movimiento. Es de vital importancia',
        'icon': Icons.accessibility_new,
      },
      {
        'title': 'Tip 2',
        'text': 'Asegúrate de que todos comprendan antes de empezar',
        'icon': Icons.lightbulb,
      },
      {
        'title': 'Tip 3',
        'text': 'Controla grupos grandes para evitar choques o lesiones.',
        'icon': Icons.people,
      },
      {
        'title': 'Tip 4',
        'text': 'Puedes evaluar: participación, esfuerzo y trabajo en equipo.',
        'icon': Icons.event_available,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Botón Regresar
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 8),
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

                const SizedBox(height: 16),

                // 👇 CONTENEDOR AZUL CON VIDEO DE YOUTUBE
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      color: Colors.lightBlue.shade100,
                      height: 200,
                      child: YoutubePlayer(
                        controller: _youtubeController,
                        showVideoProgressIndicator: true,
                        progressIndicatorColor: Colors.blue,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Carrusel de tips
                SizedBox(
                  height: 110,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: tips.length,
                    onPageChanged: (index) {
                      setState(() => _currentTipIndex = index);
                    },
                    itemBuilder: (context, index) {
                      final tip = tips[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1E6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(tip['icon'], color: Colors.orange, size: 40),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      tip['title'],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      tip['text'],
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // Indicadores
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    tips.length,
                    (index) => Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: _currentTipIndex == index
                            ? Colors.blue
                            : Colors.grey.shade400,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Calendario
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: SizedBox(
                    height: 400,
                    child: TableCalendar(
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: DateTime.now(),
                      availableGestures: AvailableGestures.horizontalSwipe,
                      calendarStyle: const CalendarStyle(
                        todayDecoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                      headerStyle: const HeaderStyle(
                        formatButtonVisible: false,
                        titleCentered: true,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Barra inferior
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.grey,
        iconSize: 26,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _selectedIndex == -1 ? 0 : _selectedIndex,
        onTap: _onItemTapped,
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
            icon: Icon(Icons.bookmark_outline),
            label: "Recursos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_activity_outlined),
            label: "Actividades",
          ),
        ],
      ),
    );
  }
}
