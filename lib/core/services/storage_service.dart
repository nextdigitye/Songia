import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class StorageService {
  Future<String> saveSongLocally(String originalPath) async {
    final directory = await getApplicationDocumentsArguments();
    final fileName = p.basename(originalPath);
    final savedPath = p.join(directory.path, fileName);
    
    final file = File(originalPath);
    await file.copy(savedPath);
    
    return savedPath;
  }

  Future<Directory> getApplicationDocumentsArguments() async {
    return await getApplicationDocumentsDirectory();
  }
}
