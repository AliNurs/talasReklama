import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/services/image_compres_service.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';

import '../models/create_ad_request.dart';
import 'create_ad_remote_datasource.dart';

class CreateAdRemoteDataSourceImpl implements CreateAdRemoteDataSource {
  final Dio dio;
  final AuthLocalDataSource localDataSource;
  final ImageCompressService imageCompressService;

  CreateAdRemoteDataSourceImpl({
    required this.dio,
    required this.localDataSource,
    required this.imageCompressService,
  });

  @override
  Future<void> createAd(
    CreateAdRequest request,
    List<String> imagePaths,
  ) async {
    try {
      final map = request.toJson();
      final formData = FormData();

      map.forEach((key, value) {
        formData.fields.add(MapEntry(key, value.toString()));
      });

      for (final path in imagePaths) {
        // Compress the image. It will return a .jpg file.
        final compressedFile = await imageCompressService.compressImage(path);
        final fileToUpload = compressedFile ?? File(path);

        // Use the filename from the actual file we are uploading.
        // If it's compressed, it ends in .jpg.
        // This ensures mismatch between Extension and MimeType is avoided.
        final fileName = fileToUpload.path.split('/').last;

        formData.files.add(
          MapEntry(
            'images',
            await MultipartFile.fromFile(fileToUpload.path, filename: fileName),
          ),
        );
      }

      final token = await localDataSource.getToken();
      final options = token != null
          ? Options(headers: {'Authorization': 'Bearer $token'})
          : null;

      if (token != null) {
        log("Adding token to request: Bearer $token");
      } else {
        log("No token found");
      }

      await dio.post('api/ads/create/', data: formData, options: options);
    } on DioException catch (e) {
      log("DioException: ${e.message}");
      log("Response Status: ${e.response?.statusCode}");
      log("Response Data: ${e.response?.data}");
      rethrow;
    } catch (e) {
      log("Unknown error: $e");
      rethrow;
    }
  }
}
