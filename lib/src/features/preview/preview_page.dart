import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:video_player/video_player.dart';
import '../../core/models/media_item.dart';

class PreviewPage extends StatefulWidget {
  final Object? item;
  const PreviewPage({super.key, required this.item});

  @override
  State<PreviewPage> createState() => _PreviewPageState();
}

class _PreviewPageState extends State<PreviewPage> {
  VideoPlayerController? _videoController;
  ChewieController? _chewie;

  MediaItem get _media => widget.item as MediaItem;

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

  @override
  void dispose() {
    _chewie?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = _media;
    return Scaffold(
      appBar: AppBar(
        title: Text(media.fileName),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.download_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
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