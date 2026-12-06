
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker picker = ImagePicker();
  bool loading = false;

  Future<void> pickVideo() async {
    if (loading) return;

    try {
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
    } catch (e) {
      showMessage('Video select nahi ho saka.');
    }
  }

  Future<void> pickPhoto() async {
    try {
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
    } catch (e) {
      showMessage('Photo select nahi ho saka.');
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget homeTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: purple.withValues(alpha: .18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: purple, size: 27),
            ),
            const SizedBox(width: 14),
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
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white54),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text(
          'VIXORA',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Create your magic',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Your creative video and photo studio',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 22),

            InkWell(
              onTap: pickVideo,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 145,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7138C9),
                      Color(0xFF32165F),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      size: 35,
                      color: Colors.white,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'New Project',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Select a video and start editing'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            homeTile(
              'Photo Editor',
              'Edit photos and beauty tools',
              Icons.photo_outlined,
              pickPhoto,
            ),
            const SizedBox(height: 12),

            homeTile(
              'AI Video Copy',
              'Create edits inspired by a reference style',
              Icons.auto_awesome,
              () => showMessage('AI Video Copy engine abhi add nahi hua.'),
            ),
            const SizedBox(height: 12),

            homeTile(
              'Templates',
              'Explore creative templates',
              Icons.dashboard_outlined,
              () => showMessage('Templates abhi development mein hain.'),
            ),
            const SizedBox(height: 12),

            homeTile(
              'Face Smooth',
              'Photo aur video beauty tools',
              Icons.face_retouching_natural,
              pickPhoto,
            ),

            const SizedBox(height: 25),
            const Text(
              'YOUR PROJECTS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.video_library_outlined,
                    size: 35,
                    color: Colors.white38,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your projects will appear here',
                    style: TextStyle(color: Colors.white60),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: panel,
        selectedItemColor: purple,
        unselectedItemColor: Colors.white54,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) pickVideo();
          if (index == 2) pickPhoto();
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            label: 'Projects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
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
  State<VideoEditorScreen> createState() =>
      _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  late VideoPlayerController controller;
  bool ready = false;
  double speed = 1;
  double volume = 1;
  double smoothness = 0;
  String lipstick = 'Red';

  final List<String> tools = [
    'Edit',
    'Audio',
    'Text',
    'Effects',
    'Overlay',
    'Captions',
    'Filters',
    'Adjust',
    'Stickers',
    'Face Smooth',
    'Lipstick',
    'Split',
    'Trim',
    'Delete',
    'Speed',
    'Volume',
    'Crop',
    'Mask',
    'Animation',
    'Transition',
    'AI Video Copy',
    'Remove BG',
    'Auto Reframe',
    'Stabilize',
    'Export Audio',
  ];

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    controller = VideoPlayerController.file(File(widget.path));

    try {
      await controller.initialize();
      await controller.setLooping(true);

      if (mounted) {
        setState(() => ready = true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Video open nahi hua.')),
        );
      }
    }
  }

  @override
  void dispose() {
    if (ready) controller.dispose();
    super.dispose();
  }

  void showTool(String name) {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      if (name == 'Speed') ...[
                        Text('Speed: ${speed.toStringAsFixed(2)}x'),
                        Slider(
                          value: speed,
                          min: .25,
                          max: 2,
                          divisions: 7,
                          activeColor: purple,
                          onChanged: (v) async {
                            setSheetState(() => speed = v);
                            if (ready) {
                              await controller.setPlaybackSpeed(v);
                            }
                          },
                        ),
                      ] else if (name == 'Volume') ...[
                        Text('Volume: ${(volume * 100).round()}%'),
                        Slider(
                          value: volume,
                          onChanged: (v) async {
                            setSheetState(() => volume = v);
                            if (ready) await controller.setVolume(v);
                          },
                        ),
                      ] else if (name == 'Face Smooth') ...[
                        const Text('Face Smoothness'),
                        Slider(
                          value: smoothness,
                          min: 0,
                          max: 100,
                          divisions: 20,
                          activeColor: purple,
                          label: smoothness.round().toString(),
                          onChanged: (v) {
                            setSheetState(() => smoothness = v);
                          },
                        ),
                        const Text(
                          'Face detection and actual video beauty engine '
                          'will be connected in a later development stage.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ] else if (name == 'Lipstick') ...[
                        const Text('Choose lipstick colour'),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: [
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
                                setSheetState(() => lipstick = color);
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Lip detection and video lipstick engine '
                          'will be connected later.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ] else ...[
                        const Text(
                          'This editing tool is planned. Its full '
                          'editing engine is not connected yet.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ],

                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: purple,
                          ),
                          onPressed: () => Navigator.pop(sheetContext),
                          child: const Text('Done'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('VIXORA Editor'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Export engine abhi add nahi hua.'),
                ),
              );
            },
            child: const Text('Export'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                margin: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: ready
                      ? AspectRatio(
                          aspectRatio: controller.value.aspectRatio,
                          child: VideoPlayer(controller),
                        )
                      : const CircularProgressIndicator(
                          color: purple,
                        ),
                ),
              ),
            ),

            if (ready) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: VideoProgressIndicator(
                  controller,
                  allowScrubbing: true,
                  colors: const VideoProgressColors(
                    playedColor: purple,
                    bufferedColor: Colors.white30,
                    backgroundColor: Colors.white12,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => controller.seekTo(Duration.zero),
                    icon: const Icon(Icons.replay),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (controller.value.isPlaying) {
                          controller.pause();
                        } else {
                          controller.play();
                        }
                      });
                    },
                    icon: Icon(
                      controller.value.isPlaying
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_fill,
                      color: purple,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ],

            const Divider(color: Colors.white12),

            const Padding(
              padding: EdgeInsets.all(8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'TIMELINE',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),

            Container(
              height: 65,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.movie, color: purple),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: purple.withValues(alpha: .22),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: purple),
                      ),
                      child: const Center(
                        child: Text(
                          'Video Clip',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'EDITING TOOLS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 92,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: tools.length,
                itemBuilder: (context, index) {
                  final name = tools[index];

                  return InkWell(
                    onTap: () => showTool(name),
                    child: SizedBox(
                      width: 78,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 43,
                            height: 43,
                            decoration: BoxDecoration(
                              color: panel,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.tune,
                              color: purple,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: const TextStyle(fontSize: 10),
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
  String lipstick = 'Red';

  void showPhotoTool(String name) {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (name == 'Face Smooth') ...[
                      Text('Smoothness: ${smoothness.round()}%'),
                      Slider(
                        value: smoothness,
                        min: 0,
                        max: 100,
                        divisions: 20,
                        activeColor: purple,
                        onChanged: (v) {
                          setSheetState(() => smoothness = v);
                        },
                      ),
                      const Text(
                        'Real face-smoothing processing engine '
                        'will be connected in a later stage.',
                        style: TextStyle(color: Colors.white60),
                      ),
                    ] else if (name == 'Lipstick') ...[
                      const Text('Select lipstick colour'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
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
                              setSheetState(() => lipstick = color);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Lip detection engine will be connected later.',
                        style: TextStyle(color: Colors.white60),
                      ),
                    ],

                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: purple,
                        ),
                        onPressed: () => Navigator.pop(sheetContext),
                        child: const Text('Done'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tools = [
      'Face Smooth',
      'Lipstick',
      'Retouch',
      'Filters',
      'Adjust',
      'Crop',
      'Stickers',
      'Background',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('VIXORA Photo Editor'),
        backgroundColor: bg,
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Photo export engine abhi add nahi hua.'),
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(
                  File(widget.path),
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Text('Photo could not be opened'),
                  ),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'PHOTO EDITING TOOLS',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tools.length,
              itemBuilder: (context, index) {
                final name = tools[index];

                return InkWell(
                  onTap: () => showPhotoTool(name),
                  child: SizedBox(
                    width: 85,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: panel,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.tune,
                            color: purple,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 11),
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
