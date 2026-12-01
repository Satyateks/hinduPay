import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/astrologer.dart';
import '../repositories/astrologer_repository.dart';

class GetAstrologers {
  final AstrologerRepository repository;

  GetAstrologers({required this.repository});

  Future<Either<Failure, List<Astrologer>>> call({
    String? category,
    String? query,
  }) async {
    return repository.getAstrologers(category: category, query: query);
  }
}
