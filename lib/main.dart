import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_player/video_player.dart';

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

  void _openGallery(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GalleryScreen()),
    );
  }

  Future<void> _pickPhoto(BuildContext context) async {
    try {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file == null || !context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PhotoPreviewScreen(path: file.path),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo picker could not open: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0874D8), Color(0xFF063B83), navy],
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
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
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
                      const Text('Video create', style: TextStyle(
                        color: Color(0xFF53708D),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      )),
                      const SizedBox(height: 3),
                      const Row(
                        children: [
                          Expanded(child: Text('Get started', style: TextStyle(
                            color: Color(0xFF10263D),
                            fontSize: 29,
                            fontWeight: FontWeight.w900,
                          ))),
                          Icon(Icons.chevron_right, color: blue, size: 30),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(child: _startCard(
                            icon: Icons.add_box_rounded,
                            title: 'New video',
                            onTap: () => _openGallery(context),
                          )),
                          const SizedBox(width: 12),
                          Expanded(child: _startCard(
                            icon: Icons.image_rounded,
                            title: 'Edit photo',
                            onTap: () => _pickPhoto(context),
                          )),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text('Quick tools', style: TextStyle(
                        color: Color(0xFF10263D),
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      )),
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
            Icon(icon, color: navy, size: 38),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(
              color: Color(0xFF101D2A),
              fontSize: 19,
              fontWeight: FontWeight.w800,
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
      Icon(icon,
        color: active ? const Color(0xFF071B30) : Colors.blueGrey,
        size: 25),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(
        color: active ? const Color(0xFF071B30) : Colors.blueGrey,
        fontSize: 11,
        fontWeight: active ? FontWeight.bold : FontWeight.normal,
      )),
    ],
  );
}

// In-app gallery powered by photo_manager.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  bool loading = true;
  bool permissionDenied = false;
  String errorMessage = '';
  int tab = 0; // 0 = Videos, 1 = Photos
  List<AssetEntity> allAssets = [];
  final Set<AssetEntity> selected = {};
  AssetPathEntity? album;
  List<AssetPathEntity> albums = [];

  List<AssetEntity> get visibleAssets => allAssets
      .where((asset) => tab == 0
          ? asset.type == AssetType.video
          : asset.type == AssetType.image)
      .toList();

  @override
  void initState() {
    super.initState();
    _loadGallery();
  }

  Future<void> _loadGallery() async {
    setState(() {
      loading = true;
      permissionDenied = false;
      errorMessage = '';
    });
    try {
      final permission = await PhotoManager.requestPermissionExtend();
      if (!permission.isAuth && !permission.hasAccess) {
        if (!mounted) return;
        setState(() {
          loading = false;
          permissionDenied = true;
        });
        return;
      }

      final paths = await PhotoManager.getAssetPathList(
        type: RequestType.common,
        hasAll: true,
      );
      if (paths.isEmpty) {
        if (!mounted) return;
        setState(() {
          albums = [];
          allAssets = [];
          loading = false;
        });
        return;
      }

      final chosenAlbum = paths.first;
      final assets = await chosenAlbum.getAssetListPaged(page: 0, size: 300);
      if (!mounted) return;
      setState(() {
        albums = paths;
        album = chosenAlbum;
        allAssets = assets;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorMessage = 'Gallery could not be loaded: $e';
      });
    }
  }

  Future<void> _changeAlbum(AssetPathEntity? path) async {
    if (path == null) return;
    setState(() {
      album = path;
      loading = true;
      selected.clear();
    });
    try {
      final assets = await path.getAssetListPaged(page: 0, size: 300);
      if (!mounted) return;
      setState(() {
        allAssets = assets;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorMessage = 'Album could not be opened: $e';
      });
    }
  }

  void _toggleAsset(AssetEntity asset) {
    setState(() {
      if (selected.contains(asset)) {
        selected.remove(asset);
      } else {
        selected.add(asset);
      }
    });
  }

  Future<void> _addSelected() async {
    if (selected.isEmpty) return;
    final chosen = selected.toList()
      ..sort((a, b) =>
    (a.createDateSecond ?? 0).compareTo(b.createDateSecond ?? 0));
    final videos = chosen.where((a) => a.type == AssetType.video).toList();
    final photos = chosen.where((a) => a.type == AssetType.image).toList();
    final asset = videos.isNotEmpty
        ? videos.first
        : (photos.isNotEmpty ? photos.first : null);
    if (asset == null) return;

    try {
      final file = await asset.file;
      if (!mounted) return;
      if (file == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('This media file is not available on device.')),
        );
        return;
      }
      if (asset.type == AssetType.video) {
        Navigator.push(context, MaterialPageRoute(
          builder: (_) => VideoEditorScreen(path: file.path),
        ));
      } else {
        Navigator.push(context, MaterialPageRoute(
          builder: (_) => PhotoPreviewScreen(path: file.path),
        ));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open selected media: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final assets = visibleAssets;
    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        title: const Text('Select media',
          style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (albums.isNotEmpty)
            PopupMenuButton<AssetPathEntity>(
              icon: const Icon(Icons.folder_open, color: cyan),
              onSelected: _changeAlbum,
              itemBuilder: (context) => albums.map((path) =>
                PopupMenuItem(value: path, child: Text(path.name))).toList(),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                _GalleryTab(
                  title: 'Videos',
                  active: tab == 0,
                  onTap: () => setState(() => tab = 0),
                ),
                const SizedBox(width: 24),
                _GalleryTab(
                  title: 'Photos',
                  active: tab == 1,
                  onTap: () => setState(() => tab = 1),
                ),
                const Spacer(),
                Text('${assets.length} items',
                  style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator(color: cyan))
                : permissionDenied
                    ? _GalleryMessage(
                        icon: Icons.photo_library_outlined,
                        message: 'VIXORA ko photos aur videos dikhane ki permission chahiye.',
                        buttonText: 'Open settings',
                        onPressed: PhotoManager.openSetting,
                      )
                    : errorMessage.isNotEmpty
                        ? _GalleryMessage(
                            icon: Icons.error_outline,
                            message: errorMessage,
                            buttonText: 'Try again',
                            onPressed: _loadGallery,
                          )
                        : assets.isEmpty
                            ? const Center(child: Text(
                                'Is tab mein koi media nahi mila.',
                                style: TextStyle(color: Colors.white60)))
                            : GridView.builder(
                                padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                                gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 5,
                                    mainAxisSpacing: 5,
                                  ),
                                itemCount: assets.length,
                                itemBuilder: (context, index) {
                                  final asset = assets[index];
                                  final isSelected = selected.contains(asset);
                                  return GestureDetector(
                                    onTap: () => _toggleAsset(asset),
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Container(
                                          color: tile,
                                          child: _AssetThumbnail(asset: asset),
                                        ),
                                        if (asset.type == AssetType.video)
                                          Positioned(
                                            left: 5,
                                            bottom: 5,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 5, vertical: 3),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(.65),
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              child: Text(_duration(asset.videoDuration),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold)),
                                            ),
                                          ),
                                        Positioned(
                                          right: 6,
                                          top: 6,
                                          child: Container(
                                            width: 25,
                                            height: 25,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: isSelected ? cyan : Colors.black45,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: isSelected ? cyan : Colors.white70,
                                                width: 1.3,
                                              ),
                                            ),
                                            child: isSelected
                                                ? Text('${selected.toList().indexOf(asset) + 1}',
                                                    style: const TextStyle(
                                                      color: ink,
                                                      fontWeight: FontWeight.w900,
                                                      fontSize: 12))
                                                : const SizedBox.shrink(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            decoration: const BoxDecoration(
              color: Color(0xFF111923),
              border: Border(top: BorderSide(color: Colors.white10)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text('${selected.length} selected',
                    style: const TextStyle(color: Colors.white70)),
                ),
                FilledButton(
                  onPressed: selected.isEmpty ? null : _addSelected,
                  style: FilledButton.styleFrom(
                    backgroundColor: cyan,
                    foregroundColor: ink,
                    disabledBackgroundColor: tile,
                    disabledForegroundColor: Colors.white38,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26, vertical: 13),
                  ),
                  child: Text('Add (${selected.length})',
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _duration(Duration duration) {
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _GalleryTab extends StatelessWidget {
  final String title;
  final bool active;
  final VoidCallback onTap;
  const _GalleryTab({
    required this.title,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Text(title, style: TextStyle(
          color: active ? cyan : Colors.white60,
          fontSize: 16,
          fontWeight: active ? FontWeight.w800 : FontWeight.w500,
        )),
        const SizedBox(height: 7),
        if (active)
          Container(width: 34, height: 3,
            decoration: BoxDecoration(
              color: cyan, borderRadius: BorderRadius.circular(4)))
        else
          const SizedBox(height: 3),
      ],
    ),
  );
}

class _AssetThumbnail extends StatelessWidget {
  final AssetEntity asset;
  const _AssetThumbnail({required this.asset});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: asset.thumbnailDataWithSize(const ThumbnailSize(240, 240)),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: Icon(Icons.image, color: Colors.white24));
        }
        final bytes = snapshot.data;
        if (bytes == null) {
          return const Center(child: Icon(Icons.broken_image,
            color: Colors.white38));
        }
        return Image.memory(bytes, fit: BoxFit.cover);
      },
    );
  }
}

class _GalleryMessage extends StatelessWidget {
  final IconData icon;
  final String message;
  final String buttonText;
  final Future<void> Function() onPressed;
  const _GalleryMessage({
    required this.icon,
    required this.message,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: cyan),
          const SizedBox(height: 14),
          Text(message, textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => onPressed(),
            style: FilledButton.styleFrom(
              backgroundColor: cyan, foregroundColor: ink),
            child: Text(buttonText),
          ),
        ],
      ),
    ),
  );
}

class PhotoPreviewScreen extends StatelessWidget {
  final String path;
  const PhotoPreviewScreen({super.key, required this.path});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: ink,
    appBar: AppBar(
      title: const Text('Photo preview'),
      backgroundColor: ink,
    ),
    body: Center(
      child: Image.file(File(path), fit: BoxFit.contain),
    ),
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
      if (!mounted) {
        await c.dispose();
        return;
      }
      c.addListener(() {
        if (mounted) setState(() {});
      });
      setState(() {
        controller = c;
        loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video could not be loaded: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  String _time(Duration duration) {
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _toolTap(String name) {
    setState(() => selectedTool = name);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name tool ka editing action abhi connect nahi hai.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final initialized = c != null && c.value.isInitialized;
    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Video Editing',
          style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: cyan,
                foregroundColor: ink,
                padding: const EdgeInsets.symmetric(horizontal: 18),
              ),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(
                  'Export abhi connect nahi hai. Edited video render karne ke liye export engine add karna hoga.',
                )),
              ),
              child: const Text('Export',
                style: TextStyle(fontWeight: FontWeight.w800)),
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
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Center(
                child: loading
                    ? const CircularProgressIndicator(color: cyan)
                    : initialized
                        ? AspectRatio(
                            aspectRatio: c.value.aspectRatio,
                            child: VideoPlayer(c),
                          )
                        : const Icon(Icons.video_file,
                            size: 60, color: Colors.white54),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                IconButton(
                  onPressed: !initialized ? null : () {
                    c.value.isPlaying ? c.pause() : c.play();
                  },
                  icon: Icon(
                    c?.value.isPlaying == true
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    color: cyan,
                    size: 38,
                  ),
                ),
                const Spacer(),
                Text(
                  initialized
                      ? '${_time(c.value.position)} / ${_time(c.value.duration)}'
                      : '00:00 / 00:00',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12, 4, 12, 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF111923),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(children: [
                  Icon(Icons.timeline, color: cyan, size: 18),
                  SizedBox(width: 7),
                  Text('Timeline',
                    style: TextStyle(fontWeight: FontWeight.bold)),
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
                    if (initialized)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(_time(c.value.duration),
                          style: const TextStyle(color: Colors.white70)),
                      ),
                  ]),
                ),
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
  double playbackSpeed = 1.0;
  double brightness = 0;
  double contrast = 1.0;
  double trimStart = 0;
  double trimEnd = 1;
  String addedText = '';
  String selectedFilter = 'Original';

  final List<Duration> splitPoints = [];

  final List<(IconData, String)> tools = const [
    (Icons.tune, 'Edit'),
    (Icons.content_cut, 'Split'),
    (Icons.speed, 'Speed'),
    (Icons.music_note, 'Audio'),
    (Icons.text_fields, 'Text'),
    (Icons.auto_awesome, 'Effects'),
    (Icons.filter, 'Filters'),
    (Icons.wb_sunny_outlined, 'Adjust'),
    (Icons.crop, 'Crop'),
    (Icons.volume_up, 'Volume'),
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

      if (!mounted) {
        await c.dispose();
        return;
      }

      c.addListener(() {
        if (mounted) setState(() {});
      });

      setState(() {
        controller = c;
        loading = false;
        trimEnd = c.value.duration.inMilliseconds.toDouble();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video loading error: $e')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  String _time(Duration duration) {
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _playPause() {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;

    if (c.value.isPlaying) {
      c.pause();
    } else {
      c.play();
    }
  }

  Future<void> _splitVideo() async {
    final c = controller;
    if (c == null) return;

    final position = c.value.position;

    if (position <= Duration.zero ||
        position >= c.value.duration) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Move the playhead inside the clip first.')),
      );
      return;
    }

    setState(() {
      splitPoints.add(position);
      splitPoints.sort((a, b) => a.compareTo(b));
      selectedTool = 'Split';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Split marker added at ${_time(position)}')),
    );
  }

  Future<void> _changeSpeed() async {
    final c = controller;
    if (c == null) return;

    final speed = await showModalBottomSheet<double>(
      context: context,
      backgroundColor: const Color(0xFF151D29),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Playback speed',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  children: [0.5, 0.75, 1.0, 1.5, 2.0].map((value) {
                    return ChoiceChip(
                      label: Text('${value}x'),
                      selected: playbackSpeed == value,
                      onSelected: (_) => Navigator.pop(context, value),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );

    if (speed == null || !mounted) return;

    setState(() => playbackSpeed = speed);
    await c.setPlaybackSpeed(speed);
  }

  Future<void> _addText() async {
    final textController = TextEditingController(text: addedText);

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF151D29),
        title: const Text('Add text'),
        content: TextField(
          controller: textController,
          autofocus: true,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Type your text here...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              context,
              textController.text,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    textController.dispose();

    if (result == null || !mounted) return;
    setState(() {
      addedText = result;
      selectedTool = 'Text';
    });
  }
    double videoVolume = 1.0;
  String selectedEffect = 'None';

  void _toolTap(String tool) {
    setState(() => selectedTool = tool);

    switch (tool) {
      case 'Edit':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit tools selected')),
        );
        break;

      case 'Split':
        _splitVideo();
        break;

      case 'Speed':
        _changeSpeed();
        break;

      case 'Audio':
        _showAudioPanel();
        break;

      case 'Text':
        _addText();
        break;

      case 'Effects':
        _showEffectsPanel();
        break;

      case 'Filters':
        _showFiltersPanel();
        break;

      case 'Adjust':
        _showAdjustPanel();
        break;

      case 'Crop':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Crop tool selected')),
        );
        break;

      case 'Volume':
        _showAudioPanel();
        break;
    }
  }

  void _showAudioPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151D29),
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Audio & Volume',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Video Volume',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Slider(
                      value: videoVolume,
                      min: 0,
                      max: 1,
                      divisions: 10,
                      label: '${(videoVolume * 100).round()}%',
                      onChanged: (value) {
                        setSheetState(() => videoVolume = value);
                        controller?.setVolume(value);
                      },
                    ),
                    Text(
                      '${(videoVolume * 100).round()}%',
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Music and audio-track importing will need an audio editing feature.',
                      style: TextStyle(color: Colors.white54),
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

  void _showEffectsPanel() {
    final effects = [
      'None',
      'Fade',
      'Glow',
      'Vintage',
      'Vignette',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151D29),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Video Effects',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: effects.map((effect) {
                    return ChoiceChip(
                      label: Text(effect),
                      selected: selectedEffect == effect,
                      onSelected: (_) {
                        setState(() => selectedEffect = effect);
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showFiltersPanel() {
    final filters = [
      'Original',
      'Warm',
      'Cool',
      'Mono',
      'Vintage',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151D29),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose Filter',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: filters.map((filter) {
                    return ChoiceChip(
                      label: Text(filter),
                      selected: selectedFilter == filter,
                      onSelected: (_) {
                        setState(() => selectedFilter = filter);
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAdjustPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151D29),
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Adjust Video',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Brightness',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Slider(
                      value: brightness,
                      min: -0.5,
                      max: 0.5,
                      onChanged: (value) {
                        setSheetState(() => brightness = value);
                        setState(() {});
                      },
                    ),
                    const Text(
                      'Contrast',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Slider(
                      value: contrast,
                      min: 0.7,
                      max: 1.3,
                      onChanged: (value) {
                        setSheetState(() => contrast = value);
                        setState(() {});
                      },
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          setSheetState(() {
                            brightness = 0;
                            contrast = 1;
                          });
                          setState(() {});
                        },
                        child: const Text('Reset'),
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

  ColorFilter _getColorFilter() {
    final b = brightness * 255;
    final c = contrast;
    final offset = 128 * (1 - c) + b;

    final matrix = <double>[
      c, 0, 0, 0, offset,
      0, c, 0, 0, offset,
      0, 0, c, 0, offset,
      0, 0, 0, 1, 0,
    ];

    if (selectedFilter == 'Mono') {
      return const ColorFilter.matrix([
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0, 0, 0, 1, 0,
      ]);
    }

    return ColorFilter.matrix(matrix);
  }
    Widget _buildPreview() {
    if (loading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF9B5CFF)),
      );
    }

    if (controller == null || !controller!.value.isInitialized) {
      return const Center(
        child: Text(
          'Video could not be loaded',
          style: TextStyle(color: Colors.white70),
        ),
      );
    }

    return Center(
      child: AspectRatio(
        aspectRatio: controller!.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ColorFiltered(
              colorFilter: _getColorFilter(),
              child: VideoPlayer(controller!),
            ),

            if (addedText.isNotEmpty)
              Positioned(
                top: 30,
                left: 15,
                right: 15,
                child: Text(
                  addedText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),

            GestureDetector(
              onTap: _playPause,
              child: Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  controller!.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow,
                  color: Colors.white,
                  size: 38,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    final c = controller;

    if (c == null || !c.value.isInitialized) {
      return const SizedBox.shrink();
    }

    final duration = c.value.duration;
    final position = c.value.position;

    final maxValue = duration.inMilliseconds > 0
        ? duration.inMilliseconds.toDouble()
        : 1.0;

    final currentValue = position.inMilliseconds
        .toDouble()
        .clamp(0.0, maxValue);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(
        color: Color(0xFF151326),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Timeline',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '${_time(position)} / ${_time(duration)}',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF9B5CFF),
              inactiveTrackColor: Colors.white24,
              thumbColor: Colors.white,
              trackHeight: 4,
            ),
            child: Slider(
              min: 0,
              max: maxValue,
              value: currentValue,
              onChanged: (value) {
                c.seekTo(
                  Duration(milliseconds: value.round()),
                );
              },
            ),
          ),

          Row(
            children: [
              const Icon(
                Icons.movie_outlined,
                color: Color(0xFF9B5CFF),
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Video Clip',
                style: TextStyle(color: Colors.white70),
              ),
              const Spacer(),
              Text(
                '${playbackSpeed}x',
                style: const TextStyle(
                  color: Color(0xFFB58BFF),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          if (splitPoints.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: splitPoints.map((point) {
                return Chip(
                  backgroundColor: const Color(0xFF302044),
                  label: Text(
                    'Split ${_time(point)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildToolButton(IconData icon, String name) {
    final isSelected = selectedTool == name;

    return GestureDetector(
      onTap: () => _toolTap(name),
      child: Container(
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF302044)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color(0xFFB58BFF)
                  : Colors.white70,
              size: 25,
            ),
            const SizedBox(height: 7),
            Text(
              name,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFFB58BFF)
                    : Colors.white70,
                fontSize: 11,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      color: const Color(0xFF090812),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tools.map((tool) {
            return _buildToolButton(tool.$1, tool.$2);
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _exportVideo() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Video export engine is not connected yet.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090812),

      appBar: AppBar(
        backgroundColor: const Color(0xFF090812),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'VIXORA Editor',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF9B5CFF),
                foregroundColor: Colors.white,
              ),
              onPressed: _exportVideo,
              child: const Text('Export'),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: _buildPreview(),
            ),
          ),

          _buildTimeline(),

          _buildToolbar(),
        ],
      ),
    );
  }
}
