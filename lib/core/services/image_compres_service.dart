import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ImageCompressService {
  Future<File?> compressImage(String filePath) async {
    try {
      final file = File(filePath);
      if (!file.existsSync()) {
        return null;
      }

      final tempDir = await getTemporaryDirectory();
      // Generate a unique filename with .jpg extension to match the compression format
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_compressed.jpg';
      final targetPath = p.join(tempDir.path, fileName);

      // Compress to JPEG with reduced quality and resolution
      final result = await FlutterImageCompress.compressAndGetFile(
        filePath,
        targetPath,
        quality: 60, // Adjusted quality
        minWidth: 1080,
        minHeight: 1080,
        format: CompressFormat.jpeg,
      );

      if (result != null) {
        return File(result.path);
      }
      return file;
    } catch (e) {
      // Fallback to original
      return File(filePath);
    }
  }
}
