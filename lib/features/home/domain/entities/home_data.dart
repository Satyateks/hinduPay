import 'package:equatable/equatable.dart';

class Home extends Equatable {
  final List<HomeQuickAction> quickActions;
  final List<HomeBankAccount> bankAccounts;
  final HomeDailyHoroscope? dailyHoroscope;
  final List<HomeAstrologer> astrologers;
  final List<HomePooja> poojas;
  final List<HomeTemple> temples;
  final HomeBanner? promoBanner;
  final List<HomeCause> causes;
  final List<HomeShopCategory> shopCategories;
  final List<HomeProduct> bestsellers;

  // Legacy fields retained for backward compatibility with other modules if referenced
  final HomeAstrology? astrology;
  final List<HomeActivity> upcomingActivities;
  final List<HomeRecommendation> recommendations;
  final List<HomeBanner> banners;
  final List<HomePandit> pandits;
  final List<HomeSupportItem> supportItems;

  const Home({
    this.quickActions = const [],
    this.bankAccounts = const [],
    this.dailyHoroscope,
    this.astrologers = const [],
    this.poojas = const [],
    this.temples = const [],
    this.promoBanner,
    this.causes = const [],
    this.shopCategories = const [],
    this.bestsellers = const [],
    this.astrology,
    this.upcomingActivities = const [],
    this.recommendations = const [],
    this.banners = const [],
    this.pandits = const [],
    this.supportItems = const [],
  });

  @override
  List<Object?> get props => [
        quickActions,
        bankAccounts,
        dailyHoroscope,
        astrologers,
        poojas,
        temples,
        promoBanner,
        causes,
        shopCategories,
        bestsellers,
        astrology,
        upcomingActivities,
        recommendations,
        banners,
        pandits,
        supportItems,
      ];
}

class HomeQuickAction extends Equatable {
  final String id;
  final String title;
  final String icon;
  final String route;

  const HomeQuickAction({
    required this.id,
    required this.title,
    required this.icon,
    this.route = '/main/upi',
  });

  @override
  List<Object?> get props => [id, title, icon, route];
}

class HomeBankAccount extends Equatable {
  final String id;
  final String bankName;
  final String maskedAccount;
  final String shortCode;
  final int accentColorValue;
  final double balance;
  final bool showViewBalanceButton;

  const HomeBankAccount({
    required this.id,
    required this.bankName,
    required this.maskedAccount,
    required this.shortCode,
    required this.accentColorValue,
    required this.balance,
    this.showViewBalanceButton = true,
  });

  @override
  List<Object?> get props => [
        id,
        bankName,
        maskedAccount,
        shortCode,
        accentColorValue,
        balance,
        showViewBalanceButton,
      ];
}

class HomeDailyHoroscope extends Equatable {
  final String title;
  final List<int> luckyColorValues;
  final String mood;
  final String auspiciousTime;
  final String luckyNumber;
  final String route;

  const HomeDailyHoroscope({
    required this.title,
    required this.luckyColorValues,
    required this.mood,
    required this.auspiciousTime,
    required this.luckyNumber,
    this.route = '/main/horoscope',
  });

  @override
  List<Object?> get props => [
        title,
        luckyColorValues,
        mood,
        auspiciousTime,
        luckyNumber,
        route,
      ];
}

class HomeAstrologer extends Equatable {
  final String id;
  final String name;
  final String image;
  final List<String> specialties;
  final String languages;
  final int experienceYears;
  final double rating;
  final String reviewCountLabel;
  final bool isFavorite;

  const HomeAstrologer({
    required this.id,
    required this.name,
    required this.image,
    required this.specialties,
    required this.languages,
    required this.experienceYears,
    required this.rating,
    required this.reviewCountLabel,
    this.isFavorite = false,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        image,
        specialties,
        languages,
        experienceYears,
        rating,
        reviewCountLabel,
        isFavorite,
      ];
}

class HomeTemple extends Equatable {
  final String id;
  final String name;
  final String image;
  final String location;

  const HomeTemple({
    required this.id,
    required this.name,
    required this.image,
    required this.location,
  });

  @override
  List<Object?> get props => [id, name, image, location];
}

class HomeCause extends Equatable {
  final String id;
  final String category;
  final String title;
  final String image;
  final double targetAmount;
  final double collectedAmount;

  const HomeCause({
    required this.id,
    this.category = 'Seva Daan',
    required this.title,
    required this.image,
    this.targetAmount = 0,
    this.collectedAmount = 0,
  });

  double get progress {
    if (targetAmount <= 0) return 0;
    return (collectedAmount / targetAmount).clamp(0.0, 1.0);
  }

  @override
  List<Object?> get props => [
        id,
        category,
        title,
        image,
        targetAmount,
        collectedAmount,
      ];
}

class HomePooja extends Equatable {
  final String id;
  final String name;
  final String subName;
  final String image;
  final double price;
  final double originalPrice;
  final double rating;
  final String reviewCountLabel;
  final bool isFavorite;

  const HomePooja({
    required this.id,
    required this.name,
    required this.subName,
    required this.image,
    required this.price,
    this.originalPrice = 0,
    this.rating = 4.8,
    this.reviewCountLabel = '1k+',
    this.isFavorite = false,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        subName,
        image,
        price,
        originalPrice,
        rating,
        reviewCountLabel,
        isFavorite,
      ];
}

class HomeShopCategory extends Equatable {
  final String id;
  final String title;
  final String image;
  final String route;

  const HomeShopCategory({
    required this.id,
    required this.title,
    required this.image,
    this.route = '/main/store',
  });

  @override
  List<Object?> get props => [id, title, image, route];
}

class HomeProduct extends Equatable {
  final String id;
  final String title;
  final String image;
  final double price;
  final double originalPrice;
  final double rating;
  final String reviewCountLabel;
  final bool isFavorite;

  const HomeProduct({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCountLabel,
    this.isFavorite = false,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        image,
        price,
        originalPrice,
        rating,
        reviewCountLabel,
        isFavorite,
      ];
}

class HomeBanner extends Equatable {
  final String id;
  final String name;
  final String subtitle;
  final String badgeText;
  final String ctaText;
  final String image;
  final double price;
  final String route;

  const HomeBanner({
    required this.id,
    required this.name,
    this.subtitle = '',
    this.badgeText = '',
    this.ctaText = 'Donate Now',
    required this.image,
    this.price = 0,
    this.route = '/main/donation',
  });

  @override
  List<Object?> get props => [
        id,
        name,
        subtitle,
        badgeText,
        ctaText,
        image,
        price,
        route,
      ];
}

class HomeAstrology extends Equatable {
  final String title;
  final String subtitle;
  final String image;

  const HomeAstrology({
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  List<Object?> get props => [title, subtitle, image];
}

class HomeActivity extends Equatable {
  final String id;
  final String title;
  final String date;
  final String image;

  const HomeActivity({
    required this.id,
    required this.title,
    required this.date,
    required this.image,
  });

  @override
  List<Object?> get props => [id, title, date, image];
}

class HomeRecommendation extends Equatable {
  final String id;
  final String title;
  final String image;
  final String type;

  const HomeRecommendation({
    required this.id,
    required this.title,
    required this.image,
    required this.type,
  });

  @override
  List<Object?> get props => [id, title, image, type];
}

class HomePandit extends Equatable {
  final String id;
  final String name;
  final String image;
  final double price;

  const HomePandit({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  @override
  List<Object?> get props => [id, name, image, price];
}

class HomeSupportItem extends Equatable {
  final String id;
  final String name;
  final String image;
  final double price;

  const HomeSupportItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  @override
  List<Object?> get props => [id, name, image, price];
}
