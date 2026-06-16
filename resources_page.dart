import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ResourcesPage extends StatefulWidget {
  const ResourcesPage({super.key});

  @override
  State<ResourcesPage> createState() => _ResourcesPageState();
}

class _ResourcesPageState extends State<ResourcesPage> {
  int _currentVideo = 0;

  final PageController _videoController = PageController();

  final List<String> _videoIds = ["dPPnBHPOZ_E", "qELDncaLfjo", "XuhbK97aiB0"];

  late List<YoutubePlayerController> _ytControllers;

  @override
  void initState() {
    super.initState();

    // Inicializar controladores de YouTube
    _ytControllers = _videoIds.map((id) {
      return YoutubePlayerController(
        initialVideoId: id,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );
    }).toList();
  }

  @override
  void dispose() {
    for (var controller in _ytControllers) {
      controller.dispose();
    }
    _videoController.dispose();
    super.dispose();
  }

  // ====== FUNCIÓN PARA ABRIR ARCHIVOS ======
  Future<void> openLocalFile(String assetPath, String fileName) async {
    try {
      final byteData = await rootBundle.load(assetPath);

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');

      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
      );

      await OpenFilex.open(file.path);
    } catch (e) {
      print("Error al abrir el archivo: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> resources = [
      {
        'title':
            'Orientaciones Pedagógicas para la Educación Física, Recreación y Deporte',
        'desc':
            'Documento sobre las orientaciones pedagógicas para recreación 77 páginas',
        'file': 'assets/resources/documento_15.pdf',
      },
      {
        'title': 'Aportes para una Historia de la Educación Física en Colombia',
        'desc': 'Historia de la educación física en Colombia',
        'file': 'assets/resources/documento_edu_fisica.pdf',
      },
      {
        'title':
            'Orientaciones curriculares para la educación física, recreación y deportes en educación básica y media',
        'desc': 'Orientaciones curriculares para la educación física.',
        'file': 'assets/resources/orientaciones_curriculares.pdf',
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
              // Botón de regresar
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

                        // Botón anterior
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

                        // Botón siguiente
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

              const SizedBox(height: 6),

              // Puntos indicadores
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

              const SizedBox(height: 16),

              // ===== LISTA DE DOCUMENTOS =====
              Column(
                children: resources.map((res) {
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
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.blue,
                          size: 30,
                        ),
                      ),
                      title: Text(
                        res['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Text(
                        res['desc']!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.download_outlined,
                          color: Colors.blue,
                        ),
                        onPressed: () {
                          final filePath = res['file']!;
                          final fileName = filePath.split('/').last;
                          openLocalFile(filePath, fileName);
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),

      // Menú inferior
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,
        currentIndex: 2,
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
