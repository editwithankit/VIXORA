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
  final ImagePicker picker = ImagePicker();
  int tab = 0;

  Future<void> pickVideo() async {
    final file = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file == null || !mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoEditorScreen(path: file.path),
      ),
    );
  }

  Future<void> pickPhoto() async {
    final file = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (file == null || !mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PhotoEditorScreen(path: file.path),
      ),
    );
  }

  void openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Widget logo() {
    return Row(
      children: [
        Image.asset(
          'assets/vixora_logo.png',
          height: 42,
          width: 42,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.movie_creation,
            color: purple,
            size: 36,
          ),
        ),
        const SizedBox(width: 9),
        const Text(
          'VIXORA',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w900,
            letterSpacing: 3,
          ),
        ),
      ],
    );
  }

  Widget featureCard(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback action,
  ) {
    return InkWell(
      onTap: action,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: purple.withOpacity(0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: purple, size: 29),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget homeBody() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Create something amazing',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        const Text(
          'Edit your photos and videos with VIXORA',
          style: TextStyle(color: Colors.white54),
        ),
        const SizedBox(height: 22),

        InkWell(
          onTap: pickVideo,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B5CFF), Color(0xFF5424A5)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.add_circle, size: 42, color: white),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'New Project',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Select videos and start editing'),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios),
              ],
            ),
          ),
        ),

        const SizedBox(height: 22),
        const Text(
          'Editing Tools',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 13),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            featureCard(
              'Photo Editor',
              'Edit your photos',
              Icons.photo,
              pickPhoto,
            ),
            featureCard(
              'AutoCut',
              'Automatic video editing',
              Icons.auto_awesome,
              () => openPage(const SimplePage(
                title: 'AutoCut',
                description: 'Automatic editing tools will be added here.',
              )),
            ),
            featureCard(
              'AI Video Copy',
              'Create edits from a reference',
              Icons.smart_display,
              () => openPage(const AiVideoPage()),
            ),
            featureCard(
              'Templates',
              'Explore editing templates',
              Icons.dashboard,
              () => openPage(const SimplePage(
                title: 'Templates',
                description: 'VIXORA templates will appear here.',
              )),
            ),
          ],
        ),

        const SizedBox(height: 25),
        const Text(
          'Recent Projects',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Column(
            children: [
              Icon(Icons.video_library_outlined,
                  size: 38, color: purple),
              SizedBox(height: 8),
              Text('No projects yet'),
              Text(
                'Your recent projects will appear here.',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget projectsBody() {
    return const Center(
      child: Text(
        'Your projects will appear here',
        style: TextStyle(color: Colors.white70),
      ),
    );
  }

  Widget profileBody() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.account_circle, size: 80, color: purple),
          const SizedBox(height: 12),
          const Text('VIXORA Profile',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          OutlinedButton.icon(
            onPressed: () => openPage(const SimplePage(
              title: 'Settings',
              description: 'VIXORA app settings',
            )),
            icon: const Icon(Icons.settings),
            label: const Text('Settings'),
          ),
        ],
      ),
    );
  }
  Widget logo() {
  return Row(
    children: [
      Image.asset(
        'assets/vixora_logo.png',
        height: 42,
        width: 42,
        fit: BoxFit.contain,
      ),
      const SizedBox(width: 9),
      const Text('VIXORA'),
    ],
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: logo(),
        actions: [
          IconButton(
            onPressed: () => openPage(const SimplePage(
              title: 'Settings',
              description: 'VIXORA app settings',
            )),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: [
          homeBody(),
          projectsBody(),
          profileBody(),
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
}

// VIDEO EDITOR

class VideoEditorScreen extends StatefulWidget {
  final String path;

  const VideoEditorScreen({super.key, required this.path});

  @override
  State<VideoEditorScreen> createState() => _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  VideoPlayerController? controller;
  bool ready = false;
  double speed = 1.0;
  double volume = 1.0;
  String selectedTool = 'Edit';

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    final video = VideoPlayerController.file(File(widget.path));
    controller = video;

    try {
      await video.initialize();
      await video.setLooping(true);
      if (mounted) setState(() => ready = true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video open nahi hua: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void showTool(String tool) {
    setState(() => selectedTool = tool);

    if (tool == 'Edit') {
      showModalBottomSheet(
        context: context,
        backgroundColor: panel,
        builder: (_) => SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.content_cut),
                title: const Text('Split'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.speed),
                title: const Text('Speed'),
                onTap: () {
                  Navigator.pop(context);
                  showSpeed();
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Delete Clip'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      );
    } else if (tool == 'Audio') {
      showSpeed();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$tool tools selected')),
      );
    }
  }

  void showSpeed() {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Playback Speed',
                  style: TextStyle(fontSize: 18)),
              Slider(
                value: speed,
                min: 0.5,
                max: 2,
                divisions: 6,
                activeColor: purple,
                label: '${speed.toStringAsFixed(1)}x',
                onChanged: (value) {
                  update(() => speed = value);
                  controller?.setPlaybackSpeed(value);
                },
              ),
              Text('${speed.toStringAsFixed(1)}x'),
            ],
          ),
        ),
      ),
    );
  }

  Widget toolButton(String name, IconData icon) {
    final active = selectedTool == name;
    return InkWell(
      onTap: () => showTool(name),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: active ? purple : white, size: 25),
            const SizedBox(height: 5),
            Text(
              name,
              style: TextStyle(
                color: active ? purple : white,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VIXORA Editor'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Video export engine abhi add karna baaki hai.',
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
          Expanded(
            flex: 5,
            child: Container(
              color: Colors.black,
              width: double.infinity,
              alignment: Alignment.center,
              child: ready && controller != null
                  ? AspectRatio(
                      aspectRatio: controller!.value.aspectRatio,
                      child: VideoPlayer(controller!),
                    )
                  : const CircularProgressIndicator(color: purple),
            ),
          ),

          Container(
            color: panel,
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    controller?.seekTo(Duration.zero);
                  },
                  icon: const Icon(Icons.skip_previous),
                ),
                IconButton(
                  iconSize: 40,
                  onPressed: () {
                    if (controller == null || !ready) return;
                    setState(() {
                      controller!.value.isPlaying
                          ? controller!.pause()
                          : controller!.play();
                    });
                  },
                  icon: Icon(
                    controller?.value.isPlaying == true
                        ? Icons.pause_circle
                        : Icons.play_circle,
                    color: purple,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    controller?.seekTo(
                      controller!.value.position +
                          const Duration(seconds: 5),
                    );
                  },
                  icon: const Icon(Icons.skip_next),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 3,
            child: Container(
              color: const Color(0xFF100D1B),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Timeline',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Container(
                    height: 65,
                    decoration: BoxDecoration(
                      color: purple.withOpacity(0.18),
                      border: Border.all(color: purple),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.movie, color: purple, size: 35),
                        SizedBox(width: 8),
                        Text('Video Clip'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (ready)
                    VideoProgressIndicator(
                      controller!,
                      allowScrubbing: true,
                      colors: const VideoProgressColors(
                        playedColor: purple,
                        bufferedColor: Colors.white24,
                        backgroundColor: Colors.white12,
                      ),
                    ),
                ],
              ),
            ),
          ),

          Container(
            color: panel,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  toolButton('Edit', Icons.content_cut),
                  toolButton('Audio', Icons.music_note),
                  toolButton('Text', Icons.text_fields),
                  toolButton('Effects', Icons.auto_awesome),
                  toolButton('Overlay', Icons.layers),
                  toolButton('Captions', Icons.closed_caption),
                  toolButton('Filters', Icons.filter),
                  toolButton('Face Smooth', Icons.face_retouching_natural),
                  toolButton('Lipstick', Icons.brush),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// PHOTO EDITOR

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
                const SnackBar(
                  content: Text('Photo processing engine abhi add karna hai.'),
                ),
              );
            },
            child: const Text('Save', style: TextStyle(color: purple)),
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
            padding: const EdgeInsets.all(16),
            color: panel,
            child: Column(
              children: [
                const Text('Face Smooth',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Slider(
                  value: smoothness,
                  min: 0,
                  max: 100,
                  activeColor: purple,
                  onChanged: (value) {
                    setState(() => smoothness = value);
                  },
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Lipstick'),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    'None',
                    'Red',
                    'Pink',
                    'Nude',
                    'Maroon',
                    'Purple',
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

// AI VIDEO COPY

class AiVideoPage extends StatelessWidget {
  const AiVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final linkController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('AI Video Copy')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.auto_awesome, color: purple, size: 50),
            const SizedBox(height: 15),
            const Text(
              'Create a similar editing style',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: linkController,
              decoration: const InputDecoration(
                hintText: 'Paste Instagram video link',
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
                        'AI backend aur reference video processing abhi add karna hai.',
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

// SIMPLE PAGES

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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17),
          ),
        ),
      ),
    );
  }
}
