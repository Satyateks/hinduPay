import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/upi_contact.dart';
import '../repositories/payment_repository.dart';

class GetRecentContacts {
  final PaymentRepository repository;

  GetRecentContacts(this.repository);

  Future<Either<Failure, List<UpiContact>>> call() {
    return repository.getRecentContacts();
  }
}
