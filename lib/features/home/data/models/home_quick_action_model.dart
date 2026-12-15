import '../../domain/entities/home_data.dart';

class HomeQuickActionModel extends HomeQuickAction {
  const HomeQuickActionModel({
    required super.id,
    required super.title,
    required super.icon,
    super.route,
  });

  factory HomeQuickActionModel.fromJson(Map<String, dynamic> json) {
    return HomeQuickActionModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      icon: json['icon']?.toString() ?? '',
      route: json['route']?.toString() ?? '/main/upi',
    );
  }
}
