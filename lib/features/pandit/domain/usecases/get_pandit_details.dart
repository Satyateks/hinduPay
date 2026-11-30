import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pandit.dart';
import '../repositories/pandit_repository.dart';

class GetPanditDetails {
  final PanditRepository repository;

  GetPanditDetails({required this.repository});

  Future<Either<Failure, PanditPoojaService>> call(String serviceId) {
    return repository.getPoojaServiceDetails(serviceId);
  }
}
