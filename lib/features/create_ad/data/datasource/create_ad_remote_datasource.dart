import '../models/create_ad_request.dart';

abstract class CreateAdRemoteDataSource {
  Future<void> createAd(CreateAdRequest request, List<String> imagePaths);
}
