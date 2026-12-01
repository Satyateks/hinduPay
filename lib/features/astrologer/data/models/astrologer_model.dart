import '../../domain/entities/astrologer.dart';

class AstrologerModel extends Astrologer {
  const AstrologerModel({
    required super.id,
    required super.name,
    required super.specialties,
    required super.languages,
    required super.experienceYears,
    required super.rating,
    required super.reviewCount,
    required super.originalRatePerMin,
    required super.ratePerMin,
    required super.imageUrl,
    required super.monthlyBookings,
    required super.bioParagraphs,
    super.isFavorite,
    super.isOnline,
  });

  factory AstrologerModel.fromJson(Map<String, dynamic> json) {
    return AstrologerModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      specialties: List<String>.from(json['specialties'] ?? const []),
      languages: List<String>.from(json['languages'] ?? const []),
      experienceYears: (json['experience_years'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
      originalRatePerMin:
          (json['original_rate_per_min'] as num?)?.toInt() ?? 0,
      ratePerMin: (json['rate_per_min'] as num?)?.toInt() ?? 0,
      imageUrl: json['image_url']?.toString() ?? '',
      monthlyBookings: (json['monthly_bookings'] as num?)?.toInt() ?? 0,
      bioParagraphs: List<String>.from(json['bio_paragraphs'] ?? const []),
      isFavorite: json['is_favorite'] == true,
      isOnline: json['is_online'] != false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialties': specialties,
      'languages': languages,
      'experience_years': experienceYears,
      'rating': rating,
      'review_count': reviewCount,
      'original_rate_per_min': originalRatePerMin,
      'rate_per_min': ratePerMin,
      'image_url': imageUrl,
      'monthly_bookings': monthlyBookings,
      'bio_paragraphs': bioParagraphs,
      'is_favorite': isFavorite,
      'is_online': isOnline,
    };
  }
}
