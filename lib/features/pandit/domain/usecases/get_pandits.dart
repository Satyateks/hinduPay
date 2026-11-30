import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pandit.dart';
import '../repositories/pandit_repository.dart';

class GetPandits {
  final PanditRepository repository;

  GetPandits({required this.repository});

  Future<Either<Failure, List<Pandit>>> call({String? poojaFilter}) async {
    return repository.getPandits(poojaFilter: poojaFilter);
  }
}

class GetPoojaServices {
  final PanditRepository repository;

  GetPoojaServices({required this.repository});

  Future<Either<Failure, List<PanditPoojaService>>> call({
    String? poojaFilter,
  }) async {
    return repository.getPoojaServices(poojaFilter: poojaFilter);
  }
}
