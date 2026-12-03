import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/astrologer.dart';
import '../../domain/repositories/astrologer_repository.dart';
import '../datasources/astrologer_remote_datasource.dart';

class AstrologerRepositoryImpl implements AstrologerRepository {
  final AstrologerRemoteDataSource remoteDataSource;

  AstrologerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Astrologer>>> getAstrologers({
    String? category,
    String? query,
  }) async {
    try {
      final result = await remoteDataSource.getAstrologers(
        category: category,
        query: query,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final result = await remoteDataSource.getCategories();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Astrologer>> getAstrologerById(String id) async {
    try {
      final result = await remoteDataSource.getAstrologerById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> toggleFavorite(String astrologerId) async {
    try {
      final isFavorite = await remoteDataSource.toggleFavorite(astrologerId);
      return Right(isFavorite);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
