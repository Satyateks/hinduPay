import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/horoscope.dart';
import '../repositories/horoscope_repository.dart';

class GetHoroscope {
  final HoroscopeRepository repository;

  GetHoroscope({required this.repository});

  Future<Either<Failure, HoroscopeReading>> call({
    required String zodiacId,
    required HoroscopeTimeframe timeframe,
  }) {
    return repository.getHoroscope(
      zodiacId: zodiacId,
      timeframe: timeframe,
    );
  }
}
