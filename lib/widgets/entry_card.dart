import 'dart:io';
import 'package:flutter/material.dart';
import '../models/journal_entry.dart';
import 'package:intl/intl.dart';

class EntryCard extends StatelessWidget {
  final JournalEntry entry;
  final VoidCallback onTap;

  const EntryCard({super.key, required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat.yMMMd().add_Hm().format(entry.dateTime);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: ListTile(
        onTap: onTap,
        leading: entry.imagePath != null
            ? Image.file(File(entry.imagePath!), width: 60, height: 60, fit: BoxFit.cover)
            : const Icon(Icons.book_outlined, size: 40),
        title: Text(entry.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$date\n${entry.content}', maxLines: 2, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
