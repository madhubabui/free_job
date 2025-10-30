import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../core/models/media_item.dart';

/// MediaService scans local storage for WhatsApp Statuses.
/// For initial version, it scans an app-local 'sample_statuses' directory if real path is not available.
/// You can later extend this to SAF or direct WhatsApp .Statuses directory on Android.
class MediaService extends ChangeNotifier {
  final List<MediaItem> _items = [];
  List<MediaItem> get items => List.unmodifiable(_items);

  Future<void> refresh() async {
    _items.clear();
    // Attempt to scan app documents/sample_statuses for demo purposes.
    final dir = await _ensureSampleMedia();
    final entities = dir.listSync().whereType<File>().toList();
    entities.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));

    for (final file in entities) {
      final isImage = _isImage(file.path);
      final isVideo = _isVideo(file.path);
      if (!isImage && !isVideo) continue;

      final stat = await file.stat();
      _items.add(MediaItem(
        id: file.path.hashCode.toString(),
        path: file.path,
        createdAt: stat.modified,
        type: isImage ? MediaType.image : MediaType.video,
      ));
    }
    notifyListeners();
  }

  Future<Directory> savedDir() async {
    final dir = await getApplicationDocumentsDirectory();
    final saved = Directory(p.join(dir.path, 'saved_statuses'));
    if (!saved.existsSync()) saved.createSync(recursive: true);
    return saved;
  }

  Future<String?> saveCopy(MediaItem item) async {
    try {
      final src = File(item.path);
      if (!await src.exists()) return null;
      final targetDir = await savedDir();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${p.basename(item.path)}';
      final dest = File(p.join(targetDir.path, fileName));
      await src.copy(dest.path);
      return dest.path;
    } catch (_) {
      return null;
    }
  }

  // Group by date label (e.g., Today, Yesterday, 2024-10-01)
  Map<String, List<MediaItem>> groupedByDay() {
    final Map<String, List<MediaItem>> map = {};
    for (final item in _items) {
      final date = DateTime(item.createdAt.year, item.createdAt.month, item.createdAt.day);
      final label = _friendlyDate(date);
      map.putIfAbsent(label, () => []);
      map[label]!.add(item);
    }
    return map;
  }

  bool _isImage(String path) => path.endsWith('.jpg') || path.endsWith('.jpeg') || path.endsWith('.png') || path.endsWith('.webp');
  bool _isVideo(String path) => path.endsWith('.mp4') || path.endsWith('.mov') || path.endsWith('.mkv');

  String _friendlyDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    if (date == today) return 'Today';
    if (date == yesterday) return 'Yesterday';
    return DateFormat('yMMMd').format(date);
  }

  Future<Directory> _ensureSampleMedia() async {
    final dir = await getApplicationDocumentsDirectory();
    final sample = Directory('${dir.path}${Platform.pathSeparator}sample_statuses');
    if (!sample.existsSync()) {
      sample.createSync(recursive: true);
      // seed with a placeholder image copied from assets is not possible here;
      // create empty placeholders instead. Users should place sample images/videos into this folder.
    }
    return sample;
  }
}
}