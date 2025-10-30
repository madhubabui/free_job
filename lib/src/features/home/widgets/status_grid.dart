import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/media_item.dart';

class StatusGrid extends StatelessWidget {
  final List<MediaItem> items;
  final Future<void> Function() onRefresh;

  const StatusGrid({super.key, required this.items, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          children: const [
            SizedBox(height: 120),
            Icon(Icons.hourglass_empty, size: 48),
            SizedBox(height: 12),
            Center(child: Text('No statuses found. Pull to refresh.')),
            SizedBox(height: 320),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () => context.push('/preview', extra: item),
            child: Hero(
              tag: item.id,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: item.type == MediaType.image
                    ? Image.file(File(item.path), fit: BoxFit.cover)
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          Container(color: Colors.black12),
                          const Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 42),
                          ),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}