import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/horoscope.dart';

abstract class HoroscopeRepository {
  Future<Either<Failure, List<ZodiacSign>>> getZodiacSigns();

  Future<Either<Failure, HoroscopeReading>> getHoroscope({
    required String zodiacId,
    required HoroscopeTimeframe timeframe,
  });

  Future<Either<Failure, bool>> toggleProductFavorite(String productId);
}
