import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/astrologer.dart';

abstract class AstrologerRepository {
  Future<Either<Failure, List<Astrologer>>> getAstrologers({
    String? category,String? query,
  });

  Future<Either<Failure, List<String>>> getCategories();

  Future<Either<Failure, Astrologer>> getAstrologerById(String id);

  Future<Either<Failure, bool>> toggleFavorite(String astrologerId);
}
