import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/astrologer.dart';
import '../repositories/astrologer_repository.dart';

class GetAstrologerById {
  final AstrologerRepository repository;

  GetAstrologerById({required this.repository});

  Future<Either<Failure, Astrologer>> call(String id) async {
    return repository.getAstrologerById(id);
  }
}
