
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const VixoraApp());
}

const bg = Color(0xFF090812);
const panel = Color(0xFF171326);
const purple = Color(0xFF9B5CFF);
const white = Colors.white;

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
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final picker = ImagePicker();

  Future<void> newProject() async {
    final file = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (!mounted || file == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoEditorScreen(path: file.path),
      ),
    );
  }

  Future<void> openPhotoEditor() async {
    final file = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (!mounted || file == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PhotoEditorScreen(path: file.path),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: purple,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.change_history,
                  color: white, size: 25),
            ),
            const SizedBox(width: 9),
            const Text(
              'VIXORA',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => openSimplePage(
              context, 'Settings', 'VIXORA Settings',
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: [
          homeBody(),
          const ProjectsPage(),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: purple.withOpacity(0.25),
        selectedIndex: tab,
        onDestinationSelected: (value) {
          setState(() => tab = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget homeBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create your story',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            'Edit videos. Create something amazing.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 22),

          InkWell(
            onTap: newProject,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 115,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF6132B5)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 22),
                  Icon(Icons.add_circle_outline,
                      size: 45, color: white),
                  SizedBox(width: 17),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('New Project',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          )),
                      Text('Start editing your video'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 22),
          const Text('Create',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 13),

          Row(
            children: [
              Expanded(
                child: homeTile(
                  Icons.image_outlined,
                  'Photo Editor',
                  openPhotoEditor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: homeTile(
                  Icons.auto_awesome,
                  'AutoCut',
                  () => openSimplePage(
                    context, 'AutoCut', 'AutoCut tools coming soon',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: homeTile(
                  Icons.smart_display_outlined,
                  'AI Video Copy',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AIVideoPage(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: homeTile(
                  Icons.grid_view_rounded,
                  'Templates',
                  () => openSimplePage(
                    context, 'Templates', 'Templates coming soon',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Text('Recent Projects',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            height: 95,
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text(
                'No projects yet',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget homeTile(IconData icon, String title, VoidCallback action) {
    return InkWell(
      onTap: action,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 105,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: purple, size: 29),
            Text(title,
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

void openSimplePage(
  BuildContext context,
  String title,
  String description,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => SimplePage(
        title: title,
        description: description,
      ),
    ),
  );
}

class SimplePage extends StatelessWidget {
  final String title;
  final String description;

  const SimplePage({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(description)),
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Your projects will appear here'),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: purple,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 12),
          Text('VIXORA User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// VIDEO EDITING SCREEN

class VideoEditorScreen extends StatefulWidget {
  final String path;

  const VideoEditorScreen({super.key, required this.path});

  @override
  State<VideoEditorScreen> createState() => _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  VideoPlayerController? controller;
  bool ready = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.file(File(widget.path))
      ..initialize().then((_) {
        if (mounted) setState(() => ready = true);
      }).catchError((error) {
        debugPrint('Video error: $error');
      });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void toolMessage(String tool) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$tool tool: processing feature will be added')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final video = controller;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('VIXORA Editor',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () => toolMessage('Export'),
            child: const Text('Export',
                style: TextStyle(color: purple, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              color: Colors.black,
              child: Center(
                child: ready && video != null
                    ? AspectRatio(
                        aspectRatio: video.value.aspectRatio,
                        child: VideoPlayer(video),
                      )
                    : const CircularProgressIndicator(color: purple),
              ),
            ),
          ),

          Container(
            color: panel,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (ready && video != null) {
                      video.seekTo(Duration.zero);
                    }
                  },
                  icon: const Icon(Icons.replay),
                ),
                IconButton(
                  onPressed: () {
                    if (ready && video != null) {
                      setState(() {
                        video.value.isPlaying
                            ? video.pause()
                            : video.play();
                      });
                    }
                  },
                  icon: Icon(
                    ready && video != null && video.value.isPlaying
                        ? Icons.pause_circle
                        : Icons.play_circle,
                    size: 38,
                    color: purple,
                  ),
                ),
                IconButton(
                  onPressed: () => toolMessage('Full screen'),
                  icon: const Icon(Icons.fullscreen),
                ),
              ],
            ),
          ),

          Container(
            height: 115,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Timeline',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 5,
                        decoration: BoxDecoration(
                          color: purple,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: purple.withOpacity(0.25),
                            border: Border.all(color: purple),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Icon(Icons.movie,
                                color: Colors.white70, size: 30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 125,
            color: panel,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  editorTool(Icons.edit, 'Edit'),
                  editorTool(Icons.content_cut, 'Split'),
                  editorTool(Icons.speed, 'Speed'),
                  editorTool(Icons.animation, 'Animation'),
                  editorTool(Icons.delete_outline, 'Delete'),
                  editorTool(Icons.flip, 'Reverse'),
                  editorTool(Icons.music_note, 'Audio'),
                  editorTool(Icons.text_fields, 'Text'),
                  editorTool(Icons.auto_awesome, 'Effects'),
                  editorTool(Icons.filter, 'Filters'),
                  editorTool(Icons.tune, 'Adjust'),
                  editorTool(Icons.emoji_emotions, 'Stickers'),
                  editorTool(Icons.layers, 'Overlay'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget editorTool(IconData icon, String name) {
    return InkWell(
      onTap: () => toolMessage(name),
      child: SizedBox(
        width: 76,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: purple, size: 26),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

// PHOTO EDITOR SCREEN

class PhotoEditorScreen extends StatefulWidget {
  final String path;

  const PhotoEditorScreen({super.key, required this.path});

  @override
  State<PhotoEditorScreen> createState() => _PhotoEditorScreenState();
}

class _PhotoEditorScreenState extends State<PhotoEditorScreen> {
  double smoothness = 0;
  String lipstick = 'None';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Editor'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Save feature coming soon')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.file(
                File(widget.path),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(18),
            color: panel,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Face Smooth'),
                Slider(
                  value: smoothness,
                  min: 0,
                  max: 100,
                  activeColor: purple,
                  onChanged: (value) {
                    setState(() => smoothness = value);
                  },
                ),
                const Text('Lipstick'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    'None', 'Red', 'Pink', 'Nude', 'Maroon', 'Purple'
                  ].map((color) {
                    return ChoiceChip(
                      label: Text(color),
                      selected: lipstick == color,
                      selectedColor: purple,
                      onSelected: (_) {
                        setState(() => lipstick = color);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// AI VIDEO PAGE

class AIVideoPage extends StatelessWidget {
  const AIVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Video Copy'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 65,
              color: purple,
            ),
            const SizedBox(height: 20),
            const Text(
              'Create videos with AI style',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Paste video link',
                filled: true,
                fillColor: panel,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'AI processing server is not connected yet',
                      ),
                    ),
                  );
                },
                child: const Text('Generate'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
