import '../../domain/entities/home_data.dart';
import 'home_astrology_model.dart';
import 'home_cause_model.dart';
import 'home_pooja_model.dart';
import 'home_quick_action_model.dart';
import 'home_sections_models.dart';
import 'home_temple_model.dart';

class HomeModel extends Home {
  const HomeModel({
    super.quickActions,
    super.bankAccounts,
    super.dailyHoroscope,
    super.astrologers,
    super.poojas,
    super.temples,
    super.promoBanner,
    super.causes,
    super.shopCategories,
    super.bestsellers,
    super.astrology,
    super.upcomingActivities,
    super.recommendations,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      quickActions: _parseList(
        json['quick_actions'],
        (item) => HomeQuickActionModel.fromJson(item as Map<String, dynamic>),
      ),
      bankAccounts: _parseList(
        json['bank_accounts'],
        (item) => HomeBankAccountModel.fromJson(item as Map<String, dynamic>),
      ),
      dailyHoroscope: json['daily_horoscope'] is Map<String, dynamic>
          ? HomeDailyHoroscopeModel.fromJson(
              json['daily_horoscope'] as Map<String, dynamic>,
            )
          : null,
      astrologers: _parseList(
        json['astrologers'],
        (item) => HomeAstrologerModel.fromJson(item as Map<String, dynamic>),
      ),
      poojas: _parseList(
        json['poojas'],
        (item) => HomePoojaModel.fromJson(item as Map<String, dynamic>),
      ),
      temples: _parseList(
        json['temples'],
        (item) => HomeTempleModel.fromJson(item as Map<String, dynamic>),
      ),
      promoBanner: json['promo_banner'] is Map<String, dynamic>
          ? HomeBannerModel.fromJson(
              json['promo_banner'] as Map<String, dynamic>,
            )
          : null,
      causes: _parseList(
        json['causes'],
        (item) => HomeCauseModel.fromJson(item as Map<String, dynamic>),
      ),
      shopCategories: _parseList(
        json['shop_categories'],
        (item) => HomeShopCategoryModel.fromJson(item as Map<String, dynamic>),
      ),
      bestsellers: _parseList(
        json['bestsellers'],
        (item) => HomeProductModel.fromJson(item as Map<String, dynamic>),
      ),
      astrology: json['astrology'] is Map<String, dynamic>
          ? HomeAstrologyModel.fromJson(
              json['astrology'] as Map<String, dynamic>,
            )
          : null,
      upcomingActivities: _parseList(
        json['upcoming_activities'],
        (item) => HomeActivityModel.fromJson(item as Map<String, dynamic>),
      ),
      recommendations: _parseList(
        json['recommendations'],
        (item) =>
            HomeRecommendationModel.fromJson(item as Map<String, dynamic>),
      ),
    );
  }

  static List<T> _parseList<T>(dynamic value, T Function(dynamic item) parser) {
    if (value is! List) return [];
    return value.map(parser).toList();
  }
}
