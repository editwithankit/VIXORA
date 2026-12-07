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
                const SizedBox(height: 9),
                const Row(children: [
                  Icon(Icons.music_note, color: Colors.white54, size: 17),
                  SizedBox(width: 7),
                  Text('Add audio',
                    style: TextStyle(color: Colors.white54, fontSize: 12)),
                ]),
                const SizedBox(height: 6),
                const Row(children: [
                  Icon(Icons.text_fields, color: Colors.white54, size: 17),
                  SizedBox(width: 7),
                  Text('Add text',
                    style: TextStyle(color: Colors.white54, fontSize: 12)),
                ]),
              ],
            ),
          ),
          SizedBox(
            height: 88,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
              scrollDirection: Axis.horizontal,
              itemCount: tools.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final tool = tools[index];
                final active = selectedTool == tool.$2;
                return GestureDetector(
                  onTap: () => _toolTap(tool.$2),
                  child: Container(
                    width: 68,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF17384A) : tile,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: active ? cyan : Colors.white10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(tool.$1,
                          color: active ? cyan : Colors.white70, size: 23),
                        const SizedBox(height: 6),
                        Text(tool.$2, style: TextStyle(
                          color: active ? cyan : Colors.white70,
                          fontSize: 11,
                          fontWeight: active
                              ? FontWeight.bold
                              : FontWeight.normal,
                        )),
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
