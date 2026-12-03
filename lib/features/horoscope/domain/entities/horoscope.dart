import 'package:equatable/equatable.dart';

enum HoroscopeTimeframe {
  yesterday('Yesterday'),
  today('Today'),
  tomorrow('Tomorrow'),
  weekly('Weekly'),
  monthly('Monthly'),
  yearly('Yearly');

  final String label;
  const HoroscopeTimeframe(this.label);
}

class ZodiacSign extends Equatable {
  final String id;
  final String name;
  final String symbol;
  final String dateRange;
  final String element;

  const ZodiacSign({
    required this.id,
    required this.name,
    required this.symbol,
    required this.dateRange,
    required this.element,
  });

  @override
  List<Object?> get props => [id, name, symbol, dateRange, element];
}

class HoroscopeRemedyProduct extends Equatable {
  final String id;
  final String name;
  final int price;
  final int originalPrice;
  final double rating;
  final int reviewCount;
  final String crystalKind;
  final String description;
  final bool isFavorite;

  const HoroscopeRemedyProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.crystalKind,
    required this.description,
    this.isFavorite = false,
  });

  int get discountPercentage {
    if (originalPrice <= price || originalPrice <= 0) return 0;
    return (((originalPrice - price) / originalPrice) * 100).round();
  }

  HoroscopeRemedyProduct copyWith({
    String? id,
    String? name,
    int? price,
    int? originalPrice,
    double? rating,
    int? reviewCount,
    String? crystalKind,
    String? description,
    bool? isFavorite,
  }) {
    return HoroscopeRemedyProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      crystalKind: crystalKind ?? this.crystalKind,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        originalPrice,
        rating,
        reviewCount,
        crystalKind,
        description,
        isFavorite,
      ];
}

class HoroscopeSection extends Equatable {
  final String id;
  final String title;
  final String prediction;
  final String remedyPrefix;
  final String firstRemedyLabel;
  final String remedyMiddle;
  final String secondRemedyLabel;
  final String remedySuffix;
  final List<HoroscopeRemedyProduct> products;

  const HoroscopeSection({
    required this.id,
    required this.title,
    required this.prediction,
    required this.remedyPrefix,
    required this.firstRemedyLabel,
    required this.remedyMiddle,
    required this.secondRemedyLabel,
    required this.remedySuffix,
    required this.products,
  });

  HoroscopeSection copyWith({
    List<HoroscopeRemedyProduct>? products,
  }) {
    return HoroscopeSection(
      id: id,
      title: title,
      prediction: prediction,
      remedyPrefix: remedyPrefix,
      firstRemedyLabel: firstRemedyLabel,
      remedyMiddle: remedyMiddle,
      secondRemedyLabel: secondRemedyLabel,
      remedySuffix: remedySuffix,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        prediction,
        remedyPrefix,
        firstRemedyLabel,
        remedyMiddle,
        secondRemedyLabel,
        remedySuffix,
        products,
      ];
}

class HoroscopeReading extends Equatable {
  final String zodiacId;
  final String zodiacName;
  final HoroscopeTimeframe timeframe;
  final List<int> luckyColorValues;
  final String mood;
  final String auspiciousTiming;
  final int luckyNumber;
  final HoroscopeSection overview;
  final List<HoroscopeSection> categories;

  const HoroscopeReading({
    required this.zodiacId,
    required this.zodiacName,
    required this.timeframe,
    required this.luckyColorValues,
    required this.mood,
    required this.auspiciousTiming,
    required this.luckyNumber,
    required this.overview,
    required this.categories,
  });

  HoroscopeReading copyWith({
    HoroscopeSection? overview,
    List<HoroscopeSection>? categories,
  }) {
    return HoroscopeReading(
      zodiacId: zodiacId,
      zodiacName: zodiacName,
      timeframe: timeframe,
      luckyColorValues: luckyColorValues,
      mood: mood,
      auspiciousTiming: auspiciousTiming,
      luckyNumber: luckyNumber,
      overview: overview ?? this.overview,
      categories: categories ?? this.categories,
    );
  }

  @override
  List<Object?> get props => [
        zodiacId,
        zodiacName,
        timeframe,
        luckyColorValues,
        mood,
        auspiciousTiming,
        luckyNumber,
        overview,
        categories,
      ];
}
