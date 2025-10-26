import 'dart:io';
import 'package:path_provider/path_provider.dart';

class StorageService {
  Future<String> saveImageFile(File file, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final newPath = '${dir.path}/$fileName';
    final newFile = await file.copy(newPath);
    return newFile.path;
  }

  Future<void> deleteImage(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
