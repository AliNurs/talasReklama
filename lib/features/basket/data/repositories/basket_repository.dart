import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';
import 'package:talas_jarnama/features/basket/data/datasource/basket_remote_datasource.dart';

abstract class BasketRepository {
  Future<List<BasketEntity>> getBasket();
  Future<void> addToBasket(int adId);
  Future<void> removeFromBasket(int adId);
}

class BasketRepositoryImpl implements BasketRepository {
  final BasketRemoteDataSource remoteDataSource;

  BasketRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<BasketEntity>> getBasket() async {
    final dtos = await remoteDataSource.getBasket();
    return dtos.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addToBasket(int adId) async {
    await remoteDataSource.addToBasket(adId);
  }

  @override
  Future<void> removeFromBasket(int adId) async {
    await remoteDataSource.removeFromBasket(adId);
  }
}
