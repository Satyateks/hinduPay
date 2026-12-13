import '../../domain/entities/home_data.dart';

class HomePoojaModel extends HomePooja {
  const HomePoojaModel({
    required super.id,
    required super.name,
    required super.subName,
    required super.image,
    required super.price,
    super.originalPrice,
    super.rating,
    super.reviewCountLabel,
    super.isFavorite,
  });

  factory HomePoojaModel.fromJson(Map<String, dynamic> json) {
    return HomePoojaModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      subName: json['subName']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      price: _toDouble(json['price']),
      originalPrice: _toDouble(json['original_price']),
      rating: _toDouble(json['rating'], fallback: 4.8),
      reviewCountLabel: json['review_count_label']?.toString() ?? '1k+',
      isFavorite: json['is_favorite'] == true,
    );
  }

  static double _toDouble(dynamic value, {double fallback = 0}) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
