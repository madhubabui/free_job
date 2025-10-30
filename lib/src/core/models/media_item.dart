import 'dart:io';

enum MediaType { image, video }

class MediaItem {
  final String id;
  final String path;
  final DateTime createdAt;
  final MediaType type;
  final bool isFavorite;
  final bool isSaved;

  const MediaItem({
    required this.id,
    required this.path,
    required this.createdAt,
    required this.type,
    this.isFavorite = false,
    this.isSaved = false,
  });

  String get fileName => path.split(Platform.pathSeparator).last;

  MediaItem copyWith({
    String? id,
    String? path,
    DateTime? createdAt,
    MediaType? type,
    bool? isFavorite,
    bool? isSaved,
  }) {
    return MediaItem(
      id: id ?? this.id,
      path: path ?? this.path,
      createdAt: createdAt ?? this.createdAt,
      type: type ?? this.type,
      isFavorite: isFavorite ?? this.isFavorite,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}