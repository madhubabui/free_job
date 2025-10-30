import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import '../../services/local_db.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  @override
  Widget build(BuildContext context) {
    final saved = LocalDb.getSavedMap(); // id -> path
    final entries = saved.entries.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: entries.isEmpty
          ? const Center(child: Text('No saved media yet.'))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: entries.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemBuilder: (context, index) {
                final path = entries[index].value;
                final exists = File(path).existsSync();
                return Stack(
                  children: [
                    Positioned.fill(
                      child: exists
                          ? Image.file(File(path), fit: BoxFit.cover)
                          : Container(
                              color: Colors.black12,
                              child: const Center(child: Icon(Icons.broken_image_outlined)),
                            ),
                    ),
                    Positioned(
                      right: 4,
                      top: 4,
                      child: IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black38,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () async {
                          await LocalDb.removeSaved(entries[index].key);
                          if (mounted) setState(() {});
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}