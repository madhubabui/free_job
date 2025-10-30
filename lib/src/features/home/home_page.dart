import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/media_service.dart';
import '../../core/models/media_item.dart';
import 'widgets/status_grid.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _service = MediaService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _service.refresh();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openDM() => context.push('/dm');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StatusPro'),
        bottom: const TabBar(
          tabs: [
            Tab(text: 'Images', icon: Icon(Icons.image_outlined)),
            Tab(text: 'Videos', icon: Icon(Icons.play_circle_outline)),
          ],
        ),
      ),
      body: AnimatedBuilder(
        animation: _service,
        builder: (context, _) {
          final images = _service.items.where((e) =&gt; e.type == MediaType.image).toList();
          final videos = _service.items.where((e) =&gt; e.type == MediaType.video).toList();
          return TabBarView(
            controller: _tabController,
            children: [
              StatusGrid(items: images, onRefresh: _service.refresh),
              StatusGrid(items: videos, onRefresh: _service.refresh),
            ],
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Status'),
          NavigationDestination(icon: Icon(Icons.download_outlined), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        onDestinationSelected: (i) {
          switch (i) {
            case 0:
              break;
            case 1:
              context.push('/saved');
              break;
            case 2:
              context.push('/favorites');
              break;
            case 3:
              context.push('/menu');
              break;
          }
        },
        selectedIndex: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openDM,
        icon: const Icon(Icons.chat_outlined),
        label: const Text('DM'),
      ),
    );
  }
}