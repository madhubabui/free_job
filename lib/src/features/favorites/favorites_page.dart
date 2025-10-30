import 'package:flutter/material.dart';
import '../../services/local_db.dart';
import '../../services/media_service.dart';
import '../../core/models/media_item.dart';
import '../home/widgets/status_grid.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final _service = MediaService();

  @override
  void initState() {
    super.initState();
    _service.refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: AnimatedBuilder(
        animation: _service,
        builder: (context, _) {
          final favIds = LocalDb.getFavoriteIds().toSet();
          final items = _service.items.where((e) => favIds.contains(e.id)).toList();
          items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return StatusGrid(items: items, onRefresh: _service.refresh);
        },
      ),
    );
  }
}