
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(const VixoraApp());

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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            const Text(
              'Create something amazing',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your video editing studio',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: purple.withValues(alpha: .45),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.movie_creation_outlined,
                    size: 42,
                    color: purple,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'New project',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Import a video and start editing.',
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EditorScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Start editing'),
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Center(
              child: Text(
                'VIXORA • Hindi + English',
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  VideoPlayerController? controller;
  bool loading = false;
  double speed = 1.0;
  double volume = 1.0;
  String ratio = 'Original';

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
    'Generate Media',
    'AI Avatar',
    'Transcript',
    'Templates',
    'Background',
    'Mask',
    'Animation',
    'Transition',
    'AI Video Copy',
    'Split',
    'Volume',
    'Replace',
    'Speed',
    'Beats',
    'Crop',
    'Duplicate',
    'Transform',
    'Auto Reframe',
    'Stabilize',
    'Camera Tracking',
    'Export Audio',
    'Isolate Voice',
    'Reduce Noise',
    'Audio Effects',
    'Enhance Voice',
    'Motion Blur',
    'Opacity',
    'Relight',
    'Eye Contact',
    'Lip Sync',
    'Video Quality',
    'Remove BG',
    'AI Remove',
    'AI Expand',
    'AI Remix',
    'Retouch',
    'Aspect Ratio',
  ];

  Future<void> importVideo() async {
    final picker = ImagePicker();

    final file = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file == null) return;

    setState(() => loading = true);

    final next = VideoPlayerController.file(
      File(file.path),
    );

    try {
      await next.initialize();
      await controller?.dispose();

      if (!mounted) {
        await next.dispose();
        return;
      }

      await next.setLooping(true);

      setState(() {
        controller = next;
        loading = false;
      });
    } catch (e) {
      await next.dispose();

      if (mounted) {
        setState(() => loading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Video could not be opened.'),
          ),
        );
      }
    }
  }

  void showTool(String name) {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white30,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (name == 'Speed') ...[
                      Text('Speed: ${speed.toStringAsFixed(2)}x'),
                      Slider(
                        value: speed,
                        min: 0.25,
                        max: 2.0,
                        divisions: 7,
                        activeColor: purple,
                        onChanged: (value) async {
                          setSheetState(() => speed = value);
                          await controller?.setPlaybackSpeed(value);
                          setState(() {});
                        },
                      ),
                    ] else if (name == 'Volume') ...[
                      Text('Volume: ${(volume * 100).round()}%'),
                      Slider(
                        value: volume,
                        min: 0,
                        max: 1,
                        divisions: 20,
                        activeColor: purple,
                        onChanged: (value) async {
                          setSheetState(() => volume = value);
                          await controller?.setVolume(value);
                          setState(() {});
                        },
                      ),
                    ] else if (name == 'Aspect Ratio') ...[
                      Wrap(
                        spacing: 8,
                        children: ['Original', '9:16', '16:9', '1:1']
                            .map((item) {
                          return ChoiceChip(
                            label: Text(item),
                            selected: ratio == item,
                            selectedColor: purple,
                            onSelected: (_) {
                              setSheetState(() => ratio = item);
                              setState(() {});
                            },
                          );
                        }).toList(),
                      ),
                    ] else ...[
                      const Text(
                        'This tool is included in the VIXORA editing plan. '
                        'Its full editing engine will be added in the next development stages.',
                        style: TextStyle(
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                    ],

                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: purple,
                        ),
                        onPressed: () => Navigator.pop(context),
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
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text(
          'VIXORA Editor',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Video export engine will be added later.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.file_upload_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: loading
                    ? const CircularProgressIndicator(
                        color: purple,
                      )
                    : c == null
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.video_library_outlined,
                                size: 55,
                                color: purple,
                              ),
                              SizedBox(height: 12),
                              Text('Import a video to start'),
                            ],
                          )
                        : AspectRatio(
                            aspectRatio: c.value.aspectRatio,
                            child: VideoPlayer(c),
                          ),
              ),
            ),
          ),

          if (c != null && c.value.isInitialized) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: VideoProgressIndicator(
                c,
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
                  onPressed: () async {
                    await c.seekTo(Duration.zero);
                  },
                  icon: const Icon(Icons.replay),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      c.value.isPlaying ? c.pause() : c.play();
                    });
                  },
                  icon: Icon(
                    c.value.isPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    size: 42,
                    color: purple,
                  ),
                ),
              ],
            ),
          ],

          const Divider(color: Colors.white12),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'EDITING TOOLS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.white70,
                ),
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
                  onTap: () => showTool(name),
                  child: SizedBox(
                    width: 88,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: panel,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.tune,
                            color: purple,
                            size: 25,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                onPressed: loading ? null : importVideo,
                icon: const Icon(Icons.video_library),
                label: const Text('Import video from gallery'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
