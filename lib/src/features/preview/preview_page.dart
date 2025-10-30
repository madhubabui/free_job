import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:video_player/video_player.dart';
import '../../core/models/media_item.dart';
import '../../services/local_db.dart';
import '../../services/media_service.dart';

class PreviewPage extends StatefulWidget {
  final Object? item;
  const PreviewPage({super.key, required this.item});

  @override
  State<PreviewPage> createState() => _PreviewPageState();
}

class _PreviewPageState extends State<PreviewPage> {
  VideoPlayerController? _videoController;
  ChewieController? _chewie;
  final _mediaService = MediaService();

  MediaItem get _media => widget.item as MediaItem;

  bool get _isFav => LocalDb.isFavorite(_media.id);

  @override
  void initState() {
    super.initState();
    if (_media.type == MediaType.video) {
      _videoController = VideoPlayerController.file(File(_media.path));
      _chewie = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: true,
        looping: false,
        allowMuting: true,
        allowFullScreen: true,
      );
    }
  }

  Future<void> _toggleFavorite() async {
    final newVal = !LocalDb.isFavorite(_media.id);
    await LocalDb.setFavorite(_media.id, newVal);
    if (mounted) setState(() {});
  }

  Future<void> _download() async {
    final savedPath = await _mediaService.saveCopy(_media);
    if (savedPath != null) {
      await LocalDb.putSaved(_media.id, savedPath);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saved to app folder')),
        );
      }
    }
  }

  @override
  void dispose() {
    _chewie?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = _media;
    final fav = _isFav;
    return Scaffold(
      appBar: AppBar(
        title: Text(media.fileName),
        actions: [
          IconButton(onPressed: _download, icon: const Icon(Icons.download_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: Center(
        child: Hero(
          tag: media.id,
          child: media.type == MediaType.image
              ? PhotoView(
                  backgroundDecoration: BoxDecoration(color: Theme.of(context).colorScheme.surface),
                  imageProvider: FileImage(File(media.path)),
                  minScale: PhotoViewComputedScale.contained,
                  maxScale: PhotoViewComputedScale.covered * 3,
                )
              : (_chewie != null
                  ? Chewie(controller: _chewie!)
                  : const CircularProgressIndicator()),
        ),
      ),
    );
  }
}