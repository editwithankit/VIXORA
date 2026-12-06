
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
            const SizedBox(height: 24),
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
                    'Import a video from your phone to preview it.',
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

      setState(() {
        controller = next;
        loading = false;
      });
    } catch (e) {
      await next.dispose();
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

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Scaffold(
      appBar: AppBar(
        title: const Text('VIXORA Editor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: loading
                      ? const CircularProgressIndicator()
                      : c == null
                          ? const Text(
                              'Import a video to preview',
                            )
                          : AspectRatio(
                              aspectRatio: c.value.aspectRatio,
                              child: VideoPlayer(c),
                            ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            if (c != null && c.value.isInitialized) ...[
              VideoProgressIndicator(
                c,
                allowScrubbing: true,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => setState(() {
                      c.value.isPlaying
                          ? c.pause()
                          : c.play();
                    }),
                    icon: Icon(
                      c.value.isPlaying
                          ? Icons.pause_circle
                          : Icons.play_circle,
                    ),
                    iconSize: 42,
                    color: purple,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: loading ? null : importVideo,
                icon: const Icon(
                  Icons.video_library_outlined,
                ),
                label: const Text(
                  'Import video from gallery',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
