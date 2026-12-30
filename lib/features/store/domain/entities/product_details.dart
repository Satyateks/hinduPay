import 'package:equatable/equatable.dart';

class ProductDetail extends Equatable {
  final String id;
  final String name;
  final String categoryTitle;
  final String description;
  final List<String> images;
  final double price;
  final double? originalPrice;
  final int? discountPercentage;
  final double? rating;
  final int? reviewCount;
  final List<ProductSizeVariant> sizes;
  final String sku;
  final List<String> categories;
  final List<String> tags;
  final String estimatedDelivery;
  final int viewingCount;
  final List<String> aboutPoints;
  final List<ProductIncludedItem> includedItems;
  final ProductInformation productInformation;
  final DeliveryInformation deliveryInformation;
  final List<StoreProduct> recommendedProducts;

  const ProductDetail({
    required this.id,
    required this.name,
    this.categoryTitle = 'Daily Pooja Essentials',
    required this.description,
    required this.images,
    required this.price,
    this.originalPrice,
    this.discountPercentage,
    this.rating,
    this.reviewCount,
    this.sizes = const [],
    this.sku = '531051-12',
    this.categories = const ['Pooja Essentials', 'Brassware'],
    this.tags = const ['bestsellers'],
    this.estimatedDelivery = '3 - 5 Business Days',
    this.viewingCount = 58,
    this.aboutPoints = const [],
    this.includedItems = const [],
    required this.productInformation,
    required this.deliveryInformation,
    this.recommendedProducts = const [],
  });

  @override
  List<Object?> get props => [
    id,
    name,
    categoryTitle,
    description,
    images,
    price,
    originalPrice,
    discountPercentage,
    rating,
    reviewCount,
    sizes,
    sku,
    categories,
    tags,
    estimatedDelivery,
    viewingCount,
    aboutPoints,
    includedItems,
    productInformation,
    deliveryInformation,
    recommendedProducts,
  ];
}

class ProductSizeVariant extends Equatable {
  final String label;
  final double price;
  final double? originalPrice;
  final String? sku;

  const ProductSizeVariant({
    required this.label,
    required this.price,
    this.originalPrice,
    this.sku,
  });

  int? get discountPercentage {
    if (originalPrice == null || originalPrice! <= price || originalPrice == 0) {
      return null;
    }
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }

  @override
  List<Object?> get props => [label, price, originalPrice, sku];
}

class ProductIncludedItem extends Equatable {
  final String id;
  final String name;
  final String image;
  final String quantity;

  const ProductIncludedItem({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
  });

  @override
  List<Object?> get props => [id, name, image, quantity];
}

class ProductInformation extends Equatable {
  final String material;
  final String finish;
  final String diameter;
  final String usage;
  final String weight;
  final String packaging;

  const ProductInformation({
    required this.material,
    required this.finish,
    required this.diameter,
    required this.usage,
    required this.weight,
    required this.packaging,
  });

  @override
  List<Object?> get props => [
    material,
    finish,
    diameter,
    usage,
    weight,
    packaging,
  ];
}

class DeliveryInformation extends Equatable {
  final String deliveryText;
  final String returnText;
  final String trustedText;

  const DeliveryInformation({
    required this.deliveryText,
    required this.returnText,
    required this.trustedText,
  });

  @override
  List<Object?> get props => [deliveryText, returnText, trustedText];
}

class StoreProduct extends Equatable {
  final String id;
  final String name;
  final String image;
  final double price;
  final double? originalPrice;
  final int? discountPercentage;
  final double? rating;
  final int? reviewCount;

  const StoreProduct({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.originalPrice,
    this.discountPercentage,
    this.rating,
    this.reviewCount,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    image,
    price,
    originalPrice,
    discountPercentage,
    rating,
    reviewCount,
  ];
}
