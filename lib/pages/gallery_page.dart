import 'dart:io';
import 'package:flutter/material.dart';
import '../models/journal_entry.dart';

class GalleryPage extends StatelessWidget {
  final List<JournalEntry> entries;
  const GalleryPage({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    final images = entries.where((e) => e.imagePath != null).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Galeri Foto')),
      body: images.isEmpty
          ? const Center(child: Text('Belum ada foto tersimpan.'))
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: images.length,
              itemBuilder: (context, i) {
                return Image.file(File(images[i].imagePath!), fit: BoxFit.cover);
              },
            ),
    );
  }
}
