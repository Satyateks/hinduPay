import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/horoscope.dart';
import '../../domain/repositories/horoscope_repository.dart';
import '../datasources/horoscope_remote_datasource.dart';

class HoroscopeRepositoryImpl implements HoroscopeRepository {
  final HoroscopeRemoteDataSource remoteDataSource;

  HoroscopeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ZodiacSign>>> getZodiacSigns() async {
    try {
      final result = await remoteDataSource.getZodiacSigns();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, HoroscopeReading>> getHoroscope({
    required String zodiacId,
    required HoroscopeTimeframe timeframe,
  }) async {
    try {
      final result = await remoteDataSource.getHoroscope(
        zodiacId: zodiacId,
        timeframe: timeframe,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> toggleProductFavorite(String productId) async {
    try {
      final result = await remoteDataSource.toggleProductFavorite(productId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
