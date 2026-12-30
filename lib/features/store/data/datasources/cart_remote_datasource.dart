import 'package:hindu_pay/core/widgets/app_img.dart';

import '../models/card_model.dart';

abstract class CartRemoteDataSource {
  Future<CartModel> getCart();
  Future<CartModel> addToCart({
    required String productId,
    required int quantity,
  });
  Future<CartModel> updateQuantity({
    required String cartItemId,
    required int quantity,
  });
  Future<CartModel> removeFromCart({required String cartItemId});
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  CartRemoteDataSourceImpl();

  static const Map<String, Map<String, dynamic>> _productCatalog = {
    'p_1': {
      'name': 'Brass Daily Pooja Thali Set',
      'image': AppImg.pujaThaliImg,
      'variant': 'Medium',
      'price': 1999,
      'original_price': 2299,
    },
    'p_2': {
      'name': 'Brass Temple Ghanti',
      'image': AppImg.ghantiImg,
      'variant': 'Medium',
      'price': 499,
      'original_price': 699,
    },
    'p_3': {
      'name': 'Brass Diya Set',
      'image': AppImg.diyaImg,
      'variant': 'Regular',
      'price': 299,
      'original_price': 399,
    },
    'rec_1': {
      'name': 'Brass Ganesha Ji Murti',
      'image': AppImg.mandirImg,
      'variant': 'Medium',
      'price': 2999,
      'original_price': 3499,
    },
    'rec_2': {
      'name': 'Brass Pooja Thali Set',
      'image': AppImg.pujaThaliImg,
      'variant': 'Medium',
      'price': 1999,
      'original_price': 2299,
    },
    'rec_3': {
      'name': 'Spiritual Rudraksha Mala',
      'image': AppImg.ghantiImg,
      'variant': 'Regular',
      'price': 2500,
      'original_price': 3100,
    },
    'rec_4': {
      'name': 'Brass Diya Set',
      'image': AppImg.diyaImg,
      'variant': 'Small',
      'price': 499,
      'original_price': 699,
    },
  };

  final List<Map<String, dynamic>> _items = [
    {
      'id': 'cart_1',
      'product_id': 'p_1',
      'name': 'Brass Daily Pooja Thali Set',
      'image': AppImg.pujaThaliImg,
      'variant': 'Medium',
      'price': 1999,
      'original_price': 2299,
      'quantity': 2,
    },
    {
      'id': 'cart_2',
      'product_id': 'rec_1',
      'name': 'Brass Ganesha Ji Murti',
      'image': AppImg.mandirImg,
      'variant': 'Medium',
      'price': 2999,
      'original_price': 3499,
      'quantity': 1,
    },
  ];

  @override
  Future<CartModel> getCart() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _buildCart();
  }

  @override
  Future<CartModel> addToCart({
    required String productId,
    required int quantity,
  }) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final existingIndex = _items.indexWhere(
      (item) => item['product_id'] == productId,
    );

    if (existingIndex != -1) {
      _items[existingIndex]['quantity'] =
          (_items[existingIndex]['quantity'] as int) + quantity;
    } else {
      final catalogItem = _productCatalog[productId];
      _items.add({
        'id': 'cart_${DateTime.now().millisecondsSinceEpoch}',
        'product_id': productId,
        'name': catalogItem?['name'] ?? 'Brass Pooja Essential',
        'image': catalogItem?['image'] ?? AppImg.pujaThaliImg,
        'variant': catalogItem?['variant'] ?? 'Medium',
        'price': catalogItem?['price'] ?? 999,
        'original_price': catalogItem?['original_price'] ?? 1299,
        'quantity': quantity,
      });
    }
    return _buildCart();
  }

  @override
  Future<CartModel> updateQuantity({
    required String cartItemId,
    required int quantity,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _items.indexWhere((item) => item['id'] == cartItemId);
    if (index != -1) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index]['quantity'] = quantity;
      }
    }
    return _buildCart();
  }

  @override
  Future<CartModel> removeFromCart({required String cartItemId}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _items.removeWhere((item) => item['id'] == cartItemId);
    return _buildCart();
  }

  CartModel _buildCart() {
    double originalSubtotal = 0;
    double discount = 0;

    for (final item in _items) {
      final price = (item['price'] as num).toDouble();
      final originalPrice =
          (item['original_price'] as num?)?.toDouble() ?? price;
      final quantity = item['quantity'] as int;
      originalSubtotal += originalPrice * quantity;
      discount += (originalPrice - price) * quantity;
    }

    final sellingTotal = originalSubtotal - discount;
    final double deliveryCharge = sellingTotal >= 499 || sellingTotal == 0
        ? 0
        : 30;
    const double couponDiscount = 0;
    final total = (sellingTotal - couponDiscount + deliveryCharge)
        .clamp(0.0, double.infinity)
        .toDouble();

    return CartModel.fromJson({
      'items': List<Map<String, dynamic>>.from(_items),
      'delivery_address': {
        'id': 'address_1',
        'name': 'Rahul Sharma',
        'phone': '98XXXXXX10',
        'address': '810, NX One, Tower 4, Amrapali Dream Valley',
        'city': 'Greater Noida',
        'state': 'Uttar Pradesh',
        'pincode': '201310',
      },
      'subtotal': originalSubtotal,
      'discount': discount,
      'delivery_charge': deliveryCharge,
      'coupon_discount': couponDiscount,
      'total': total,
    });
  }
}
