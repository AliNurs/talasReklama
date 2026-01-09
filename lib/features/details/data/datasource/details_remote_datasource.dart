import 'package:talas_jarnama/features/details/data/models/ad_detail_dto.dart';

abstract class DetailsRemoteDataSource {
  Future<AdDetailDto> getAdDetails(int id);
}
