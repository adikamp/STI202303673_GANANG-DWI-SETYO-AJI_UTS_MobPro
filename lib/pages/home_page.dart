import 'package:flutter/material.dart';
import '../models/journal_entry.dart';
import '../utils/file_storage.dart';
import '../widgets/entry_card.dart';
import 'add_entry_page.dart';
import 'gallery_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _storage = FileStorage();
  List<JournalEntry> _entries = [];

  Future<void> _loadEntries() async {
    final data = await _storage.readData('entries.json');
    setState(() {
      _entries = data.map((e) => JournalEntry.fromMap(e)).toList();
    });
  }

  Future<void> _saveEntries() async {
    await _storage.saveData('entries.json', _entries.map((e) => e.toMap()).toList());
  }

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  void _addOrEditEntry(JournalEntry entry) {
    final idx = _entries.indexWhere((e) => e.id == entry.id);
    if (idx >= 0) {
      _entries[idx] = entry;
    } else {
      _entries.add(entry);
    }
    _saveEntries();
    setState(() {});
  }

  void _deleteEntry(String id) async {
    setState(() {
      _entries.removeWhere((e) => e.id == id);
    });
    await _saveEntries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Journal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_library),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => GalleryPage(entries: _entries)),
            ),
          )
        ],
      ),
      body: _entries.isEmpty
          ? const Center(child: Text('Belum ada catatan.'))
          : ListView.builder(
              itemCount: _entries.length,
              itemBuilder: (context, i) {
                final e = _entries[i];
                return EntryCard(
                  entry: e,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddEntryPage(
                          existing: e,
                          onSave: _addOrEditEntry,
                        ),
                      ),
                    );
                    _loadEntries();
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEntryPage(onSave: _addOrEditEntry),
            ),
          );
          _loadEntries();
        },
      ),
    );
  }
}
