import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:photo_manager/
  photo_manager.dart';

void main() => runApp(const VixoraApp());

const navy = Color(0xFF06152F);
const blue = Color(0xFF087BDE);
const cyan = Color(0xFF12D6E8);
const ink = Color(0xFF090D14);
const tile = Color(0xFF151D29);
const pale = Color(0xFFEAF8FF);

class VixoraApp extends StatelessWidget {
  const VixoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VIXORA',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cyan,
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

  Future<void> _pickMedia(BuildContext context) async {
    final picker = ImagePicker();
    try {
      final files = await picker.pickMultipleMedia();
      if (files.isEmpty || !context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SelectedMediaScreen(files: files),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Media picker could not open: $e')),
      );
    }
  }

  Future<void> _pickPhoto(BuildContext context) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null || !context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PhotoPreviewScreen(path: file.path),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0874D8), Color(0xFF063B83), Color(0xFF06152F)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 10),
                child: Row(
                  children: [
                    const Icon(Icons.play_circle_fill, color: cyan, size: 38),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('VIXORA', style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          )),
                          Text('Video Editor & Maker',
                              style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.settings_outlined, size: 27),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8FBFF),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(18, 24, 18, 20),
                    children: [
                      const Text('Video create',
                          style: TextStyle(color: Color(0xFF53708D), fontSize: 15,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Expanded(
                            child: Text('Get started',
                              style: TextStyle(color: Color(0xFF10263D),
                                  fontSize: 29, fontWeight: FontWeight.w900)),
                          ),
                          Icon(Icons.chevron_right, color: blue, size: 30),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: _startCard(
                              icon: Icons.add_box_rounded,
                              title: 'New video',
                              onTap: () => _pickMedia(context),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _startCard(
                              icon: Icons.image_rounded,
                              title: 'Edit photo',
                              onTap: () => _pickPhoto(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text('Quick tools',
                          style: TextStyle(color: Color(0xFF10263D),
                              fontSize: 19, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1.15,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 10,
                        children: const [
                          _QuickTool(Icons.cut, 'AutoCut'),
                          _QuickTool(Icons.face_retouching_natural, 'Retouch'),
                          _QuickTool(Icons.auto_awesome, 'AI generator'),
                          _QuickTool(Icons.add_photo_alternate, 'Photo tools'),
                          _QuickTool(Icons.camera_alt_outlined, 'Shoot and record'),
                          _QuickTool(Icons.auto_fix_high, 'Auto enhance'),
                          _QuickTool(Icons.crop, 'Cover maker'),
                          _QuickTool(Icons.closed_caption, 'Auto captions'),
                          _QuickTool(Icons.content_cut, 'AI clipper'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: const Color(0xFFF8FBFF),
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _BottomItem(Icons.edit, 'Edit', true),
                    _BottomItem(Icons.dashboard_outlined, 'Templates', false),
                    _BottomItem(Icons.auto_awesome, 'AI Lab', false),
                    _BottomItem(Icons.folder_outlined, 'Projects', false),
                    _BottomItem(Icons.person_outline, 'Me', false),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _startCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 142,
        decoration: BoxDecoration(
          color: pale,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFD4F0FF)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF06152F), size: 38),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(
              color: Color(0xFF101D2A), fontSize: 19, fontWeight: FontWeight.w800,
            )),
          ],
        ),
      ),
    );
  }
}

class _QuickTool extends StatelessWidget {
  final IconData icon;
  final String title;
  const _QuickTool(this.icon, this.title);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFF25394B), size: 30),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF24394D), fontSize: 12)),
      ],
    );
  }
}

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _BottomItem(this.icon, this.label, this.active);

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: active ? const Color(0xFF071B30) : Colors.blueGrey,
          size: 25),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(
        color: active ? const Color(0xFF071B30) : Colors.blueGrey,
        fontSize: 11, fontWeight: active ? FontWeight.bold : FontWeight.normal,
      )),
    ],
  );
}

class SelectedMediaScreen extends StatelessWidget {
  final List<XFile> files;
  const SelectedMediaScreen({super.key, required this.files});

  @override
  Widget build(BuildContext context) {
    final videos = files.where((f) =>
      f.mimeType?.startsWith('video/') ?? _isVideo(f.path)).toList();
    final photos = files.where((f) =>
      f.mimeType?.startsWith('image/') ?? !_isVideo(f.path)).toList();

    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        title: const Text('Select Media', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: files.isEmpty ? null : () {
              if (videos.isNotEmpty) {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => VideoEditorScreen(path: videos.first.path),
                ));
              } else if (photos.isNotEmpty) {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => PhotoPreviewScreen(path: photos.first.path),
                ));
              }
            },
            child: const Text('Add', style: TextStyle(color: cyan, fontSize: 16)),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Text('Videos', style: TextStyle(color: cyan, fontWeight: FontWeight.bold)),
                SizedBox(width: 28),
                Text('Photos', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 5, mainAxisSpacing: 5,
              ),
              itemCount: files.length,
              itemBuilder: (context, index) {
                final file = files[index];
                final isVideo = _isVideo(file.path);
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: tile,
                      child: isVideo
                        ? const Center(child: Icon(Icons.video_file, color: Colors.white70, size: 34))
                        : Image.file(File(file.path), fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image)),
                    ),
                    Positioned(
                      right: 6, top: 6,
                      child: CircleAvatar(
                        radius: 12, backgroundColor: cyan,
                        child: Text('${index + 1}', style: const TextStyle(
                          color: ink, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    if (isVideo)
                      const Positioned(
                        right: 6, bottom: 6,
                        child: Icon(Icons.play_circle_fill, color: Colors.white, size: 22),
                      ),
                  ],
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF111923),
            child: Row(
              children: [
                Expanded(child: Text('${files.length} media selected',
                    style: const TextStyle(color: Colors.white70))),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: cyan,
                      foregroundColor: ink),
                  onPressed: () {
                    if (videos.isNotEmpty) {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) => VideoEditorScreen(path: videos.first.path),
                      ));
                    } else if (photos.isNotEmpty) {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) => PhotoPreviewScreen(path: photos.first.path),
                      ));
                    }
                  },
                  child: Text('Add (${files.length})'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

bool _isVideo(String path) {
  final p = path.toLowerCase();
  return p.endsWith('.mp4') || p.endsWith('.mov') ||
      p.endsWith('.mkv') || p.endsWith('.webm') || p.endsWith('.3gp');
}

class PhotoPreviewScreen extends StatelessWidget {
  final String path;
  const PhotoPreviewScreen({super.key, required this.path});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: ink,
    appBar: AppBar(title: const Text('Photo preview'), backgroundColor: ink),
    body: Center(child: Image.file(File(path), fit: BoxFit.contain)),
  );
}

class VideoEditorScreen extends StatefulWidget {
  final String path;
  const VideoEditorScreen({super.key, required this.path});

  @override
  State<VideoEditorScreen> createState() => _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  VideoPlayerController? controller;
  bool loading = true;
  String selectedTool = 'Edit';

  final tools = const [
    (Icons.content_cut, 'Trim'),
    (Icons.music_note, 'Music'),
    (Icons.text_fields, 'Text'),
    (Icons.emoji_emotions_outlined, 'Sticker'),
    (Icons.auto_awesome, 'Effect'),
    (Icons.filter, 'Filter'),
    (Icons.tune, 'Adjust'),
    (Icons.speed, 'Speed'),
    (Icons.crop, 'Crop'),
    (Icons.rotate_right, 'Rotate'),
  ];

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      final c = VideoPlayerController.file(File(widget.path));
      await c.initialize();
      if (!mounted) { await c.dispose(); return; }
      c.addListener(() { if (mounted) setState(() {}); });
      setState(() { controller = c; loading = false; });
    } catch (_) {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  String _time(Duration d) =>
      '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Video Editing', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: cyan,
                  foregroundColor: ink, padding: const EdgeInsets.symmetric(horizontal: 18)),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(
                  'Export is not connected yet. Add a video export package to render the edited file.')),
              ),
              child: const Text('Export'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.fromLTRB(12, 6, 12, 8),
              width: double.infinity,
              color: Colors.black,
              child: Center(
                child: loading
                  ? const CircularProgressIndicator(color: cyan)
                  : c != null && c.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: c.value.aspectRatio,
                        child: VideoPlayer(c),
                      )
                    : const Icon(Icons.video_file, size: 60, color: Colors.white54),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                IconButton(
                  onPressed: c == null ? null : () {
                    c.value.isPlaying ? c.pause() : c.play();
                  },
                  icon: Icon(c?.value.isPlaying == true ? Icons.pause : Icons.play_arrow,
                      color: cyan, size: 34),
                ),
                const Spacer(),
                Text(c != null && c.value.isInitialized
                    ? '${_time(c.value.position)} / ${_time(c.value.duration)}'
                    : '00:00 / 00:00',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12, 4, 12, 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF111923),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(children: [
                  Icon(Icons.timeline, color: cyan, size: 18),
                  SizedBox(width: 7),
                  Text('Timeline', style: TextStyle(fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 10),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF17384A),
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(color: cyan),
                  ),
                  child: Row(children: [
                    const SizedBox(width: 9),
                    const Icon(Icons.movie, color: cyan),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('Video clip')),
                    if (c != null && c.value.isInitialized)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(_time(c.value.duration),
                                                   style: const TextStyle(color: Colors.white70),
                        ),
                      ),
                  ]),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Editing tools',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final tool in tools)
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                selectedTool = tool.$2;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${tool.$2} tool selected',
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: 72,
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: selectedTool == tool.$2
                                    ? const Color(0xFF17384A)
                                    : tile,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: selectedTool == tool.$2
                                      ? cyan
                                      : Colors.white24,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(tool.$1, color: cyan, size: 24),
                                  const SizedBox(height: 6),
                                  Text(
                                    tool.$2,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
