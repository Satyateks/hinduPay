import '../../domain/entities/product_details.dart';

class ProductDetailModel extends ProductDetail {
  const ProductDetailModel({
    required super.id,
    required super.name,
    super.categoryTitle,
    required super.description,
    required super.images,
    required super.price,
    super.originalPrice,
    super.discountPercentage,
    super.rating,
    super.reviewCount,
    super.sizes,
    super.sku,
    super.categories,
    super.tags,
    super.estimatedDelivery,
    super.viewingCount,
    super.aboutPoints,
    required super.includedItems,
    required super.productInformation,
    required super.deliveryInformation,
    required super.recommendedProducts,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      categoryTitle:
          json['category_title']?.toString() ?? 'Daily Pooja Essentials',
      description: json['description']?.toString() ?? '',

      images: (json['images'] as List<dynamic>? ?? [])
          .map((item) => item.toString())
          .toList(),

      price: (json['price'] as num?)?.toDouble() ?? 0,

      originalPrice: (json['original_price'] as num?)?.toDouble(),

      discountPercentage: (json['discount_percentage'] as num?)?.toInt(),

      rating: (json['rating'] as num?)?.toDouble(),

      reviewCount: (json['review_count'] as num?)?.toInt(),

      sizes: (json['sizes'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                ProductSizeVariantModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),

      sku: json['sku']?.toString() ?? '531051-12',

      categories: (json['categories'] as List<dynamic>? ?? ['Pooja Essentials'])
          .map((item) => item.toString())
          .toList(),

      tags: (json['tags'] as List<dynamic>? ?? ['bestsellers'])
          .map((item) => item.toString())
          .toList(),

      estimatedDelivery:
          json['estimated_delivery']?.toString() ?? '14 January - 19 January',

      viewingCount: (json['viewing_count'] as num?)?.toInt() ?? 58,

      aboutPoints: (json['about_points'] as List<dynamic>? ?? [])
          .map((item) => item.toString())
          .toList(),

      includedItems: (json['included_items'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                ProductIncludedItemModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),

      productInformation: ProductInformationModel.fromJson(
        json['product_information'] as Map<String, dynamic>? ?? {},
      ),

      deliveryInformation: DeliveryInformationModel.fromJson(
        json['delivery_information'] as Map<String, dynamic>? ?? {},
      ),

      recommendedProducts:
          (json['recommended_products'] as List<dynamic>? ?? [])
              .map(
                (item) => RecommendedProductModel.fromJson(
                  item as Map<String, dynamic>,
                ),
              )
              .toList(),
    );
  }
}

class ProductSizeVariantModel extends ProductSizeVariant {
  const ProductSizeVariantModel({
    required super.label,
    required super.price,
    super.originalPrice,
    super.sku,
  });

  factory ProductSizeVariantModel.fromJson(Map<String, dynamic> json) {
    return ProductSizeVariantModel(
      label: json['label']?.toString() ?? 'Regular',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      originalPrice: (json['original_price'] as num?)?.toDouble(),
      sku: json['sku']?.toString(),
    );
  }
}

class ProductIncludedItemModel extends ProductIncludedItem {
  const ProductIncludedItemModel({
    required super.id,
    required super.name,
    required super.image,
    required super.quantity,
  });

  factory ProductIncludedItemModel.fromJson(Map<String, dynamic> json) {
    return ProductIncludedItemModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
    );
  }
}

class ProductInformationModel extends ProductInformation {
  const ProductInformationModel({
    required super.material,
    required super.finish,
    required super.diameter,
    required super.usage,
    required super.weight,
    required super.packaging,
  });

  factory ProductInformationModel.fromJson(Map<String, dynamic> json) {
    return ProductInformationModel(
      material: json['material']?.toString() ?? '',
      finish: json['finish']?.toString() ?? '',
      diameter: json['diameter']?.toString() ?? '',
      usage: json['usage']?.toString() ?? '',
      weight: json['weight']?.toString() ?? '',
      packaging: json['packaging']?.toString() ?? '',
    );
  }
}

class DeliveryInformationModel extends DeliveryInformation {
  const DeliveryInformationModel({
    required super.deliveryText,
    required super.returnText,
    required super.trustedText,
  });

  factory DeliveryInformationModel.fromJson(Map<String, dynamic> json) {
    return DeliveryInformationModel(
      deliveryText: json['delivery_text']?.toString() ?? '',
      returnText: json['return_text']?.toString() ?? '',
      trustedText: json['trusted_text']?.toString() ?? '',
    );
  }
}

class RecommendedProductModel extends StoreProduct {
  const RecommendedProductModel({
    required super.id,
    required super.name,
    required super.image,
    required super.price,
    super.originalPrice,
    super.discountPercentage,
    super.rating,
    super.reviewCount,
  });

  factory RecommendedProductModel.fromJson(Map<String, dynamic> json) {
    return RecommendedProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      originalPrice: (json['original_price'] as num?)?.toDouble(),
      discountPercentage: (json['discount_percentage'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: (json['review_count'] as num?)?.toInt(),
    );
  }
}
