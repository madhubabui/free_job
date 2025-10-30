import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = [
      ListTile(
        leading: const Icon(Icons.favorite_border),
        title: const Text('Favorites'),
        onTap: () => context.push('/favorites'),
      ),
      ListTile(
        leading: const Icon(Icons.download_outlined),
        title: const Text('Saved'),
        onTap: () => context.push('/saved'),
      ),
      SwitchListTile(
        value: false,
        onChanged: (v) {},
        secondary: const Icon(Icons.autorenew),
        title: const Text('Auto Save'),
        subtitle: const Text('Automatically save viewed statuses'),
      ),
      ListTile(
        leading: const Icon(Icons.chat_bubble_outline),
        title: const Text('Direct Message'),
        onTap: () => context.push('/dm'),
      ),
      ListTile(
        leading: const Icon(Icons.color_lens_outlined),
        title: const Text('App Theme'),
        subtitle: const Text('Light • Dark • AMOLED'),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.privacy_tip_outlined),
        title: const Text('Privacy Policy'),
        onTap: () {},
      ),
      ListTile(
        leading: const Icon(Icons.info_outline),
        title: const Text('About'),
        subtitle: const Text('StatusPro - WhatsApp Status Saver'),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: ListView.separated(
        itemBuilder: (c, i) => tiles[i],
        separatorBuilder: (c, i) => const Divider(height: 1),
        itemCount: tiles.length,
      ),
    );
  }
}