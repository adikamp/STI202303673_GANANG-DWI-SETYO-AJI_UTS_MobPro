import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FileStorage {
  Future<String> _getFilePath(String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/$filename';
  }

  Future<File> _getFile(String filename) async {
    final path = await _getFilePath(filename);
    return File(path);
  }

  Future<void> saveData(String filename, List<Map<String, dynamic>> data) async {
    final file = await _getFile(filename);
    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Map<String, dynamic>>> readData(String filename) async {
    try {
      final file = await _getFile(filename);
      if (await file.exists()) {
        final content = await file.readAsString();
        return List<Map<String, dynamic>>.from(jsonDecode(content));
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
