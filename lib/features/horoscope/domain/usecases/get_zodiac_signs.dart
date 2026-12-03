import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/horoscope.dart';
import '../repositories/horoscope_repository.dart';

class GetZodiacSigns {
  final HoroscopeRepository repository;

  GetZodiacSigns({required this.repository});

  Future<Either<Failure, List<ZodiacSign>>> call() {
    return repository.getZodiacSigns();
  }
}
