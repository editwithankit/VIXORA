
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const VixoraApp());
}

const bg = Color(0xFF090812);
const panel = Color(0xFF191527);
const purple = Color(0xFF9B5CFF);
const muted = Color(0xFFAAA4B8);

class VixoraApp extends StatelessWidget {
  const VixoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VIXORA',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> openProject(BuildContext context) async {
    final picker = ImagePicker();
    final file = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file == null || !context.mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoEditorScreen(path: file.path),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(
          children: [
            Icon(Icons.movie_creation_rounded,
                color: purple, size: 28),
            SizedBox(width: 9),
            Text(
              'VIXORA',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Something Amazing',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Your creative video studio',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 22),

            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => openProject(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF9B5CFF),
                      Color(0xFF6534C7),
                    ],
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.add_circle_outline,
                        size: 48, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      'New Project',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Start editing your video',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),
            const Text(
              'Quick Tools',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                quickTool(Icons.video_library, 'Video'),
                const SizedBox(width: 12),
                quickTool(Icons.image_outlined, 'Photo'),
                const SizedBox(width: 12),
                quickTool(Icons.auto_awesome, 'AI Tools'),
              ],
            ),

            const SizedBox(height: 28),
            const Text(
              'Templates',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            SizedBox(
              height: 125,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  templateCard('Trending', Icons.trending_up,
                      const Color(0xFF44246D)),
                  templateCard('Reels', Icons.play_circle,
                      const Color(0xFF253D70)),
                  templateCard('Cinematic', Icons.movie,
                      const Color(0xFF713B46)),
                  templateCard('Vlog', Icons.camera_alt,
                      const Color(0xFF285B52)),
                ],
              ),
            ),

            const SizedBox(height: 28),
            const Text(
              'Recent Projects',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.folder_open,
                      size: 38, color: muted),
                  SizedBox(height: 9),
                  Text(
                    'No projects yet',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Your projects will appear here',
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget quickTool(IconData icon, String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, color: purple, size: 27),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget templateCard(
      String title, IconData icon, Color color) {
    return Container(
      width: 125,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 34, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class VideoEditorScreen extends StatefulWidget {
  final String path;

  const VideoEditorScreen({
    super.key,
    required this.path,
  });

  @override
  State<VideoEditorScreen> createState() =>
      _VideoEditorScreenState();
}

class _VideoEditorScreenState
    extends State<VideoEditorScreen> {
  VideoPlayerController? controller;
  bool loading = true;
  String selectedTool = 'Edit';

  final List<Map<String, dynamic>> tools = [
    {'name': 'Edit', 'icon': Icons.edit},
    {'name': 'Split', 'icon': Icons.content_cut},
    {'name': 'Speed', 'icon': Icons.speed},
    {'name': 'Animation', 'icon': Icons.animation},
    {'name': 'Delete', 'icon': Icons.delete_outline},
    {'name': 'Reverse', 'icon': Icons.fast_rewind},
    {'name': 'Audio', 'icon': Icons.music_note},
    {'name': 'Text', 'icon': Icons.text_fields},
    {'name': 'Effects', 'icon': Icons.auto_awesome},
    {'name': 'Filters', 'icon': Icons.filter_vintage},
    {'name': 'Adjust', 'icon': Icons.tune},
    {'name': 'Stickers', 'icon': Icons.emoji_emotions},
    {'name': 'Overlay', 'icon': Icons.layers},
  ];

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    try {
      final video = VideoPlayerController.file(
        File(widget.path),
      );
      await video.initialize();

      if (!mounted) {
        await video.dispose();
        return;
      }

      setState(() {
        controller = video;
        loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void showToolMessage(String name) {
    setState(() => selectedTool = name);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name tool selected'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'VIXORA Editor',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Export feature is not connected yet',
                  ),
                ),
              );
            },
            child: const Text(
              'Export',
              style: TextStyle(
                color: purple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          // VIDEO PREVIEW
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 8, 12, 6),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Center(
                  child: loading
                      ? const CircularProgressIndicator(
                          color: purple,
                        )
                      : controller != null &&
                              controller!.value.isInitialized
                          ? AspectRatio(
                              aspectRatio:
                                  controller!.value.aspectRatio,
                              child: VideoPlayer(controller!),
                            )
                          : const Icon(
                              Icons.video_file_outlined,
                              size: 55,
                              color: muted,
                            ),
                ),
              ),
            ),
          ),

          // PLAY PAUSE
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (controller == null) return;
                    setState(() {
                      controller!.value.isPlaying
                          ? controller!.pause()
                          : controller!.play();
                    });
                  },
                  icon: Icon(
                    controller?.value.isPlaying == true
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    color: purple,
                    size: 34,
                  ),
                ),
                const Spacer(),
                Text(
                  controller != null &&
                          controller!.value.isInitialized
                      ? formatDuration(
                          controller!.value.position)
                      : '0:00',
                  style: const TextStyle(color: muted),
                ),
                const Text(' / ',
                    style: TextStyle(color: muted)),
                Text(
                  controller != null &&
                          controller!.value.isInitialized
                      ? formatDuration(
                          controller!.value.duration)
                      : '0:00',
                  style: const TextStyle(color: muted),
                ),
              ],
            ),
          ),

          // TIMELINE
          Container(
            height: 135,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.timeline,
                        color: purple, size: 19),
                    SizedBox(width: 7),
                    Text(
                      'Timeline',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  height: 42,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF39265A),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: purple,
                      width: 1,
                    ),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.movie,
                          color: Colors.white70, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Video Clip',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 7),
                Container(
                  height: 25,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF263A50),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.music_note,
                          color: Colors.white70, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Audio Track',
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // SEPARATE EDITING TOOLS
          Container(
            height: 105,
            color: bg,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tools.length,
              itemBuilder: (context, index) {
                final tool = tools[index];
                final name = tool['name'] as String;
                final icon = tool['icon'] as IconData;
                final active = selectedTool == name;

                return InkWell(
                  onTap: () => showToolMessage(name),
                  child: Container(
                    width: 75,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active ? panel : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: active
                          ? Border.all(color: purple)
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          icon,
                          color: active ? purple : Colors.white70,
                          size: 25,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: active ? purple : Colors.white70,
                            fontWeight: active
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
