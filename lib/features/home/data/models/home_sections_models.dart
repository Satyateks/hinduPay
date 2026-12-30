import '../../domain/entities/home_data.dart';

class HomeBankAccountModel extends HomeBankAccount {
  const HomeBankAccountModel({
    required super.id,
    required super.bankName,
    required super.maskedAccount,
    required super.shortCode,
    required super.accentColorValue,
    required super.balance,
    super.showViewBalanceButton,
  });

  factory HomeBankAccountModel.fromJson(Map<String, dynamic> json) {
    return HomeBankAccountModel(
      id: json['id']?.toString() ?? '',
      bankName: json['bank_name']?.toString() ?? '',
      maskedAccount: json['masked_account']?.toString() ?? '',
      shortCode: json['short_code']?.toString() ?? 'BK',
      accentColorValue: _toInt(json['accent_color'], fallback: 0xFF1E56A0),
      balance: _toDouble(json['balance']),
      showViewBalanceButton: json['show_view_balance_button'] != false,
    );
  }
}

class HomeDailyHoroscopeModel extends HomeDailyHoroscope {
  const HomeDailyHoroscopeModel({
    required super.title,
    required super.luckyColorValues,
    required super.mood,
    required super.auspiciousTime,
    required super.luckyNumber,
    super.route,
  });

  factory HomeDailyHoroscopeModel.fromJson(Map<String, dynamic> json) {
    final rawColors = json['lucky_colors'];
    final colors = rawColors is List
        ? rawColors.map((e) => _toInt(e, fallback: 0xFF7B2CBF)).toList()
        : const <int>[0xFF9D4EDD, 0xFF3A86FF];
    return HomeDailyHoroscopeModel(
      title: json['title']?.toString() ?? 'Your Daily Horoscope',
      luckyColorValues: colors,
      mood: json['mood']?.toString() ?? 'Calm',
      auspiciousTime: json['auspicious_time']?.toString() ?? '09:00 AM - 11:00 AM',
      luckyNumber: json['lucky_number']?.toString() ?? '7',
      route: json['route']?.toString() ?? '/main/horoscope',
    );
  }
}

class HomeAstrologerModel extends HomeAstrologer {
  const HomeAstrologerModel({
    required super.id,
    required super.name,
    required super.image,
    required super.specialties,
    required super.languages,
    required super.experienceYears,
    required super.rating,
    required super.reviewCountLabel,
    super.isFavorite,
  });

  factory HomeAstrologerModel.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specialties'];
    final specs = rawSpecs is List
        ? rawSpecs.map((e) => e.toString()).toList()
        : const <String>[];//
    return HomeAstrologerModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      specialties: specs, 
      languages: json['languages']?.toString() ?? 'English Hindi',
      experienceYears: _toInt(json['experience_years'], fallback: 5),
      rating: _toDouble(json['rating'], fallback: 4.8),
      reviewCountLabel: json['review_count_label']?.toString() ?? '1k+',
      isFavorite: json['is_favorite'] == true,
    );
  }
}

class HomeShopCategoryModel extends HomeShopCategory {
  const HomeShopCategoryModel({
    required super.id,
    required super.title,
    required super.image,
    super.route,
  });

  factory HomeShopCategoryModel.fromJson(Map<String, dynamic> json) {
    return HomeShopCategoryModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      route: json['route']?.toString() ?? '/main/store',
    );
  }
}

class HomeProductModel extends HomeProduct {
  const HomeProductModel({
    required super.id,
    required super.title,
    required super.image,
    required super.price,
    required super.originalPrice,
    required super.rating,
    required super.reviewCountLabel,
    super.isFavorite,
  });

  factory HomeProductModel.fromJson(Map<String, dynamic> json) {
    return HomeProductModel(id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      price: _toDouble(json['price']),   
      originalPrice: _toDouble(json['original_price']),
      rating: _toDouble(json['rating'], fallback: 4.8),
      reviewCountLabel: json['review_count_label']?.toString() ?? '1k+',
      isFavorite: json['is_favorite'] == true,
    );
  }
}

class HomeBannerModel extends HomeBanner {
  const HomeBannerModel({
    required super.id,
    required super.name,
    super.subtitle,
    super.badgeText,
    super.ctaText,                        
    required super.image,
    super.price,
    super.route,   
  });    

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) {
    return HomeBannerModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      badgeText: json['badge_text']?.toString() ?? '',
      ctaText: json['cta_text']?.toString() ?? 'Donate Now',
      image: json['image']?.toString() ?? '',
      price: _toDouble(json['price']),
      route: json['route']?.toString() ?? '/main/donation',
    );
  }
}

int _toInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}

double _toDouble(dynamic value, {double fallback = 0}) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? fallback;
}



