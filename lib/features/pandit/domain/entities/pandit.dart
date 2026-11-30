import 'package:equatable/equatable.dart';

enum PanditServiceMode { pickUp, atHome, visitCenter }

extension PanditServiceModeX on PanditServiceMode {
  String get label {
    switch (this) {
      case PanditServiceMode.pickUp:
        return 'PICK UP';
      case PanditServiceMode.atHome:
        return 'AT HOME';
      case PanditServiceMode.visitCenter:
        return 'VISIT CENTER';
    }
  }
}

enum PanditPaymentMode { cash, upi }

extension PanditPaymentModeX on PanditPaymentMode {
  String get label {
    switch (this) {
      case PanditPaymentMode.cash:
        return 'Pay cash';
      case PanditPaymentMode.upi:
        return 'Pay via UPI';
    }
  }
}

class Pandit extends Equatable {
  final String id;
  final String name;
  final String specialization;
  final String imageUrl;
  final String location;
  final double rating;
  final List<String> supportedPoojas;

  const Pandit({
    required this.id,
    required this.name,
    required this.specialization,
    required this.imageUrl,
    required this.location,
    required this.rating,
    required this.supportedPoojas,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        specialization,
        imageUrl,
        location,
        rating,
        supportedPoojas,
      ];
}

class PanditPoojaService extends Equatable {
  final String id;
  final String title;
  final String category;
  final String panditId;
  final String panditName;
  final int price;
  final int originalPrice;
  final double rating;
  final String reviewCountLabel;
  final String visualKind;
  final String duration;
  final String description;

  const PanditPoojaService({
    required this.id,
    required this.title,
    required this.category,
    required this.panditId,
    required this.panditName,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCountLabel,
    required this.visualKind,
    required this.duration,
    required this.description,
  });

  int get savings => (originalPrice - price).clamp(0, originalPrice);

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        panditId,
        panditName,
        price,
        originalPrice,
        rating,
        reviewCountLabel,
        visualKind,
        duration,
        description,
      ];
}

class PanditDateOption extends Equatable {
  final DateTime date;
  final String dayNumber;
  final String weekdayShort;

  const PanditDateOption({
    required this.date,
    required this.dayNumber,
    required this.weekdayShort,
  });

  @override
  List<Object?> get props => [date, dayNumber, weekdayShort];
}

class PanditTimeSlot extends Equatable {
  final String id;
  final String label;
  final bool isAvailable;

  const PanditTimeSlot({
    required this.id,
    required this.label,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [id, label, isAvailable];
}

class SamagriItem extends Equatable {
  final String id;
  final String title;
  final String variant;
  final int price;
  final int originalPrice;
  final double rating;
  final String reviewCountLabel;
  final String visualKind;
  final bool isFavorite;

  const SamagriItem({
    required this.id,
    required this.title,
    required this.variant,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCountLabel,
    required this.visualKind,
    this.isFavorite = false,
  });

  int get savings => (originalPrice - price).clamp(0, originalPrice);

  SamagriItem copyWith({bool? isFavorite}) {
    return SamagriItem(
      id: id,
      title: title,
      variant: variant,
      price: price,
      originalPrice: originalPrice,
      rating: rating,
      reviewCountLabel: reviewCountLabel,
      visualKind: visualKind,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        variant,
        price,
        originalPrice,
        rating,
        reviewCountLabel,
        visualKind,
        isFavorite,
      ];
}

class SelectedSamagriItem extends Equatable {
  final SamagriItem item;
  final int quantity;

  const SelectedSamagriItem({
    required this.item,
    required this.quantity,
  });

  int get lineTotal => item.price * quantity;
  int get lineOriginalTotal => item.originalPrice * quantity;
  int get lineSavings => (lineOriginalTotal - lineTotal).clamp(0, lineOriginalTotal);

  SelectedSamagriItem copyWith({SamagriItem? item, int? quantity}) {
    return SelectedSamagriItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [item, quantity];
}

class PanditAddress extends Equatable {
  final String city;
  final String fullAddress;

  const PanditAddress({
    required this.city,
    required this.fullAddress,
  });

  @override
  List<Object?> get props => [city, fullAddress];
}

class PanditBookingConfirmation extends Equatable {
  final String bookingId;
  final String poojaTitle;
  final String panditName;
  final PanditDateOption date;
  final String timeSlot;
  final PanditServiceMode serviceMode;
  final PanditPaymentMode paymentMode;
  final PanditAddress address;
  final int totalPayable;
  final int totalSavings;
  final DateTime createdAt;

  const PanditBookingConfirmation({
    required this.bookingId,
    required this.poojaTitle,
    required this.panditName,
    required this.date,
    required this.timeSlot,
    required this.serviceMode,
    required this.paymentMode,
    required this.address,
    required this.totalPayable,
    required this.totalSavings,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        bookingId,
        poojaTitle,
        panditName,
        date,
        timeSlot,
        serviceMode,
        paymentMode,
        address,
        totalPayable,
        totalSavings,
        createdAt,
      ];
}
