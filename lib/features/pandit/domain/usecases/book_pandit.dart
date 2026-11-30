import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pandit.dart';
import '../repositories/pandit_repository.dart';

class BookPandit {
  final PanditRepository repository;

  BookPandit({required this.repository});

  Future<Either<Failure, PanditBookingConfirmation>> call({
    required String panditId,
    required String poojaName,
    required PanditDateOption date,
    required String timeSlot,
    required PanditServiceMode serviceMode,
    required PanditPaymentMode paymentMode,
    required PanditAddress address,
    required int totalPayable,
    required int totalSavings,
  }) {
    return repository.bookPandit(
      panditId: panditId,
      poojaName: poojaName,
      date: date,
      timeSlot: timeSlot,
      serviceMode: serviceMode,
      paymentMode: paymentMode,
      address: address,
      totalPayable: totalPayable,
      totalSavings: totalSavings,
    );
  }
}
