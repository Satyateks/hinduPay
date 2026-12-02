import '../../domain/entities/horoscope.dart';

class ZodiacSignModel extends ZodiacSign {
  const ZodiacSignModel({
    required super.id,
    required super.name,
    required super.symbol,
    required super.dateRange,
    required super.element,
  });

  factory ZodiacSignModel.fromJson(Map<String, dynamic> json) {
    return ZodiacSignModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      symbol: json['symbol']?.toString() ?? '',
      dateRange: json['date_range']?.toString() ?? '',
      element: json['element']?.toString() ?? '',
    );
  }
}

class HoroscopeRemedyProductModel extends HoroscopeRemedyProduct {
  const HoroscopeRemedyProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.originalPrice,
    required super.rating,
    required super.reviewCount,
    required super.crystalKind,
    required super.description,
    super.isFavorite,
  });

  factory HoroscopeRemedyProductModel.fromJson(Map<String, dynamic> json) {
    return HoroscopeRemedyProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      originalPrice: (json['original_price'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 100,
      crystalKind: json['crystal_kind']?.toString() ?? 'pyrite_bracelet',
      description: json['description']?.toString() ?? '',
      isFavorite: json['is_favorite'] == true,
    );
  }
}

class HoroscopeSectionModel extends HoroscopeSection {
  const HoroscopeSectionModel({
    required super.id,
    required super.title,
    required super.prediction,
    required super.remedyPrefix,
    required super.firstRemedyLabel,
    required super.remedyMiddle,
    required super.secondRemedyLabel,
    required super.remedySuffix,
    required super.products,
  });

  factory HoroscopeSectionModel.fromJson(Map<String, dynamic> json) {
    final rawProducts = (json['products'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(HoroscopeRemedyProductModel.fromJson)
        .toList();

    return HoroscopeSectionModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      prediction: json['prediction']?.toString() ?? '',
      remedyPrefix: json['remedy_prefix']?.toString() ?? 'Wear a ',
      firstRemedyLabel: json['first_remedy_label']?.toString() ?? '',
      remedyMiddle: json['remedy_middle']?.toString() ?? ' or a ',
      secondRemedyLabel: json['second_remedy_label']?.toString() ?? '',
      remedySuffix: json['remedy_suffix']?.toString() ?? '',
      products: rawProducts,
    );
  }
}

class HoroscopeReadingModel extends HoroscopeReading {
  const HoroscopeReadingModel({
    required super.zodiacId,
    required super.zodiacName,
    required super.timeframe,
    required super.luckyColorValues,
    required super.mood,
    required super.auspiciousTiming,
    required super.luckyNumber,
    required super.overview,
    required super.categories,
  });

  factory HoroscopeReadingModel.fromJson(Map<String, dynamic> json) {
    final timeframeName = json['timeframe']?.toString() ?? 'today';
    final timeframe = HoroscopeTimeframe.values.firstWhere(
      (item) => item.name == timeframeName,
      orElse: () => HoroscopeTimeframe.today,
    );

    final colors = (json['lucky_colors'] as List<dynamic>? ?? const [])
        .map((e) => (e as num).toInt())
        .toList();

    final rawCategories = (json['categories'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(HoroscopeSectionModel.fromJson)
        .toList();

    return HoroscopeReadingModel(
      zodiacId: json['zodiac_id']?.toString() ?? 'aries',
      zodiacName: json['zodiac_name']?.toString() ?? 'Aries',
      timeframe: timeframe,
      luckyColorValues: colors.isEmpty ? const [0xFFE040FB, 0xFF4F6BF6] : colors,
      mood: json['mood']?.toString() ?? 'Focused',
      auspiciousTiming:
          json['auspicious_timing']?.toString() ?? '01:22 PM - 02:39 PM',
      luckyNumber: (json['lucky_number'] as num?)?.toInt() ?? 7,
      overview: HoroscopeSectionModel.fromJson(
        Map<String, dynamic>.from(json['overview'] as Map? ?? const {}),
      ),
      categories: rawCategories,
    );
  }
}
