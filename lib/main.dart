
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
                  const Text('Import a video and start editing.'),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditorScreen(),
                        ),
                      );
                    },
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

  final ImagePicker picker = ImagePicker();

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
    if (loading) return;

    try {
      final XFile? file = await picker.pickVideo(
        source: ImageSource.gallery,
        requestFullMetadata: false,
      );

      if (file == null || !mounted) return;

      setState(() => loading = true);

      final next = VideoPlayerController.file(
        File(file.path),
      );

      await next.initialize();
      await next.setLooping(true);
      await next.setVolume(volume);
      await next.setPlaybackSpeed(speed);

      if (!mounted) {
        await next.dispose();
        return;
      }

      final old = controller;

      setState(() {
        controller = next;
        loading = false;
      });

      await old?.dispose();
    } catch (e) {
      if (mounted) {
        setState(() => loading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Video open nahi hua. Dusra video try karein.',
            ),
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
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: SafeArea(
                child: SingleChildScrollView(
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
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Abhi ratio selection preview setting hai. '
                          'Actual crop/export engine baad mein add hoga.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ] else ...[
                        const Text(
                          'This tool is included in the VIXORA editing plan. '
                          'Its full editing engine will be added in future stages.',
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
                    'Video export engine abhi add nahi hua hai.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.file_upload_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Compact video preview
            SizedBox(
              height: 230,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: loading
                      ? const CircularProgressIndicator(color: purple)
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
                              aspectRatio: c.value.aspectRatio > 0
                                  ? c.value.aspectRatio
                                  : 16 / 9,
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
              SizedBox(
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () => c.seekTo(Duration.zero),
                      icon: const Icon(Icons.replay),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (c.value.isPlaying) {
                            c.pause();
                          } else {
                            c.play();
                          }
                        });
                      },
                      icon: Icon(
                        c.value.isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                        size: 38,
                        color: purple,
                      ),
                    ),
                  ],
                ),
              ),
            ] else
              const SizedBox(height: 8),

            const Divider(color: Colors.white12, height: 1),

            const Padding(
              padding: EdgeInsets.fromLTRB(14, 9, 14, 5),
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

            // Tools remain visible and scroll horizontally
            SizedBox(
              height: 104,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: tools.length,
                itemBuilder: (context, index) {
                  final name = tools[index];

                  return InkWell(
                    onTap: () => showTool(name),
                    child: SizedBox(
                      width: 82,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: panel,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.tune,
                              color: purple,
                              size: 24,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 5, 12, 8),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  onPressed: loading ? null : importVideo,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Select video from Gallery'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
