import 'package:equatable/equatable.dart';

class Astrologer extends Equatable {
  final String id;
  final String name;
  final List<String> specialties;
  final List<String> languages;
  final int experienceYears;
  final double rating;
  final int reviewCount;
  final int originalRatePerMin;
  final int ratePerMin;
  final String imageUrl;
  final int monthlyBookings;
  final List<String> bioParagraphs;
  final bool isFavorite;
  final bool isOnline;

  const Astrologer({
    required this.id,
    required this.name,
    required this.specialties,
    required this.languages,
    required this.experienceYears,
    required this.rating,
    required this.reviewCount,
    required this.originalRatePerMin,
    required this.ratePerMin,
    required this.imageUrl,
    required this.monthlyBookings,
    required this.bioParagraphs,
    this.isFavorite = false,
    this.isOnline = true,
  });

  Astrologer copyWith({
    String? id,
    String? name,
    List<String>? specialties,
    List<String>? languages,
    int? experienceYears,
    double? rating,
    int? reviewCount,
    int? originalRatePerMin,
    int? ratePerMin,
    String? imageUrl,
    int? monthlyBookings,
    List<String>? bioParagraphs,
    bool? isFavorite,
    bool? isOnline,
  }) {
    return Astrologer(
      id: id ?? this.id,
      name: name ?? this.name,
      specialties: specialties ?? this.specialties,
      languages: languages ?? this.languages,
      experienceYears: experienceYears ?? this.experienceYears,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      originalRatePerMin: originalRatePerMin ?? this.originalRatePerMin,
      ratePerMin: ratePerMin ?? this.ratePerMin,
      imageUrl: imageUrl ?? this.imageUrl,
      monthlyBookings: monthlyBookings ?? this.monthlyBookings,
      bioParagraphs: bioParagraphs ?? this.bioParagraphs,
      isFavorite: isFavorite ?? this.isFavorite,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        specialties,
        languages,
        experienceYears,
        rating,
        reviewCount,
        originalRatePerMin,
        ratePerMin,
        imageUrl,
        monthlyBookings,
        bioParagraphs,
        isFavorite,
        isOnline,
      ];
}
