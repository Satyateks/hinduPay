import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/di/injection.dart';
import '../../domain/entities/cart.dart';
import '../../domain/entities/product_details.dart';
import '../../domain/entities/wishlist_item.dart';
import '../bloc/cart/cart_bloc.dart';
import '../bloc/cart/cart_event.dart';
import '../bloc/product_detail/product_detail_bloc.dart';
import '../bloc/product_detail/product_detail_event.dart';
import '../bloc/product_detail/product_detail_state.dart';
import '../bloc/wishlist/wishlist_bloc.dart';
import '../bloc/wishlist/wishlist_event.dart';
import '../bloc/wishlist/wishlist_state.dart';
import '../widgets/youll_love_this_too_section.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductDetailBloc>(
          create: (_) =>
              getIt<ProductDetailBloc>()
                ..add(LoadProductDetail(productId: productId)),
        ),
        BlocProvider<CartBloc>(
          create: (_) => getIt<CartBloc>()..add(const LoadCart()),
        ),
        BlocProvider<WishlistBloc>(
          create: (_) => getIt<WishlistBloc>()..add(const LoadWishlist()),
        ),
      ],
      child: const ProductDetailView(),
    );
  }
}

class ProductDetailView extends StatefulWidget {
  const ProductDetailView({super.key});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  static const Color _accentOrange = Color(0xFFEE631F);
  static const Color _discountGreen = Color(0xFF15803D);

  int _selectedImageIndex = 0;
  int _selectedSizeIndex = 1;
  int _quantity = 1;
  int _activeTabIndex = 0; // 0 = Description, 1 = Specifications
  bool _buyNowInProgress = false;

  void _syncSizeIndex(ProductDetail product) {
    if (product.sizes.isEmpty) {
      _selectedSizeIndex = 0;
      return;
    }
    if (_selectedSizeIndex >= product.sizes.length) {
      _selectedSizeIndex = 0;
    }
  }

  String _formatReviewCount(int? count) {
    if (count == null) return '0';
    if (count >= 1000) {
      final k = (count / 1000).toStringAsFixed(count % 1000 == 0 ? 0 : 1);
      return '${k}k+';
    }
    return count.toString();
  }

  void _handleAddToCart(ProductDetail product, ProductSizeVariant? variant) {
    context.read<CartBloc>().add(
      AddProductToCart(productId: product.id, quantity: _quantity),
    );
    final sizeSuffix = variant != null ? ' (${variant.label})' : '';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name}$sizeSuffix × $_quantity added to cart'),
        action: SnackBarAction(
          label: 'View Cart',
          onPressed: () => context.pushNamed('cart'),
        ),
      ),
    );
  }

  Future<void> _handleBuyNow(
    ProductDetail product,
    ProductSizeVariant? variant,
  ) async {
    if (_buyNowInProgress) return;
    setState(() => _buyNowInProgress = true);

    final cartBloc = context.read<CartBloc>();
    cartBloc.add(AddProductToCart(productId: product.id, quantity: _quantity));

    final currentCart = cartBloc.state.cart;
    final activePrice = variant?.price ?? product.price;
    final activeOriginal = variant?.originalPrice ?? product.originalPrice;

    final checkoutCart = _buildFallbackCheckoutCart(
      existingCart: currentCart,
      product: product,
      variantLabel: variant?.label ?? 'Medium',
      price: activePrice,
      originalPrice: activeOriginal,
      quantity: _quantity,
    );

    if (!mounted) return;
    setState(() => _buyNowInProgress = false);
    context.pushNamed('checkout', extra: checkoutCart);
  }

  Cart _buildFallbackCheckoutCart({
    required Cart? existingCart,
    required ProductDetail product,
    required String variantLabel,
    required double price,
    required double? originalPrice,
    required int quantity,
  }) {
    final existingItems = List<CartItem>.from(existingCart?.items ?? []);
    final idx = existingItems.indexWhere((e) => e.productId == product.id);
    if (idx != -1) {
      final old = existingItems[idx];
      existingItems[idx] = CartItem(
        id: old.id,
        productId: old.productId,
        name: old.name,
        image: old.image,
        variant: variantLabel,
        price: price,
        originalPrice: originalPrice,
        quantity: old.quantity + quantity,
      );
    } else {
      existingItems.add(
        CartItem(
          id: 'cart_${product.id}',
          productId: product.id,
          name: product.name,
          image: product.images.isNotEmpty ? product.images.first : '',
          variant: variantLabel,
          price: price,
          originalPrice: originalPrice,
          quantity: quantity,
        ),
      );
    }

    double mrpSubtotal = 0;
    double discount = 0;
    for (final item in existingItems) {
      final mrp = item.originalPrice ?? item.price;
      mrpSubtotal += mrp * item.quantity;
      discount += (mrp - item.price) * item.quantity;
    }
    final sellingTotal = mrpSubtotal - discount;
    final deliveryCharge = sellingTotal >= 499 ? 0.0 : 30.0;

    return Cart(
      items: existingItems,
      deliveryAddress: existingCart?.deliveryAddress ??
          const CartAddress(
            id: 'address_1',
            name: 'Rahul Sharma',
            phone: '98XXXXXX10',
            address: '810, NX One, Tower 4, Amrapali Dream Valley',
            city: 'Greater Noida',
            state: 'Uttar Pradesh',
            pincode: '201310',
          ),
      subtotal: mrpSubtotal,
      discount: discount,
      deliveryCharge: deliveryCharge,
      couponDiscount: existingCart?.couponDiscount ?? 0,
      total: (sellingTotal - (existingCart?.couponDiscount ?? 0) + deliveryCharge)
          .clamp(0.0, double.infinity)
          .toDouble(),
    );
  }

  void _showInfoSheet(String title, String body) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF555555),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                style: FilledButton.styleFrom(
                  backgroundColor: _accentOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text('Got it'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<ProductDetailBloc, ProductDetailState>(
          builder: (context, state) {
            if (state.status == ProductDetailStatus.initial ||
                state.status == ProductDetailStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: _accentOrange),
              );
            }
            if (state.status == ProductDetailStatus.failure) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.errorMessage ?? 'Something went wrong'),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => context.read<ProductDetailBloc>().add(
                          LoadProductDetail(
                            productId: state.product?.id ?? 'p_1',
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: _accentOrange,
                        ),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final product = state.product;
            if (product == null) {
              return const Center(child: Text('Product not available'));
            }

            _syncSizeIndex(product);
            final selectedVariant = product.sizes.isNotEmpty
                ? product.sizes[_selectedSizeIndex]
                : null;
            final activePrice = selectedVariant?.price ?? product.price;
            final activeOriginalPrice =
                selectedVariant?.originalPrice ?? product.originalPrice;
            final activeDiscount =
                selectedVariant?.discountPercentage ??
                product.discountPercentage;
            final activeSku = selectedVariant?.sku ?? product.sku;

            return Column(
              children: [
                _TopHeader(title: product.categoryTitle),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 28),
                    children: [
                      // Breadcrumb
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
                        child: Text(
                          'Homepage  >  Product  >  Product Detail',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7A7A7A),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      // Main image + thumbnails
                      _ProductGallerySection(
                        images: product.images,
                        selectedIndex: _selectedImageIndex,
                        onSelectImage: (i) =>
                            setState(() => _selectedImageIndex = i),
                      ),
                      const SizedBox(height: 16),

                      // Title + Wishlist button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1E1E1E),
                                  height: 1.25,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            _WishlistButton(product: product),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Rating row
                      if (product.rating != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: InkWell(
                            onTap: () => context.pushNamed(
                              'product-reviews',
                              pathParameters: {'productId': product.id},
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ...List.generate(
                                  5,
                                  (_) => const Icon(
                                    Icons.star_rounded,
                                    size: 17,
                                    color: _accentOrange,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  product.rating!.toStringAsFixed(1),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1E1E1E),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '(${_formatReviewCount(product.reviewCount)})',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF7A7A7A),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),

                      // Price + Original + Discount badge
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Text(
                              '₹${activePrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            if (activeOriginalPrice != null &&
                                activeOriginalPrice > activePrice) ...[
                              const SizedBox(width: 8),
                              Text(
                                '₹${activeOriginalPrice.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFF9E9E9E),
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                            if (activeDiscount != null) ...[
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _discountGreen,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '-$activeDiscount%',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Short Description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          product.description,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: Color(0xFF4A4A4A),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Size Selector
                      if (product.sizes.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Size:',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1E1E1E),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                children: List.generate(product.sizes.length, (
                                  index,
                                ) {
                                  final size = product.sizes[index];
                                  final selected = index == _selectedSizeIndex;
                                  return GestureDetector(
                                    onTap: () => setState(
                                      () => _selectedSizeIndex = index,
                                    ),
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 180,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 9,
                                      ),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? const Color(0xFFFFF3EC)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(22),
                                        border: Border.all(
                                          color: selected
                                              ? _accentOrange
                                              : const Color(0xFFDCDCDC),
                                          width: selected ? 1.4 : 1,
                                        ),
                                      ),
                                      child: Text(
                                        size.label,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: selected
                                              ? _accentOrange
                                              : const Color(0xFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],

                      // Quantity Selector
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Quantity:',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 40,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: const Color(0xFFDCDCDC),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: _quantity > 1
                                        ? () => setState(() => _quantity--)
                                        : null,
                                    icon: const Icon(Icons.remove, size: 18),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 28,
                                    child: Text(
                                      '$_quantity',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1E1E1E),
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        setState(() => _quantity++),
                                    icon: const Icon(Icons.add, size: 18),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Add to Cart + Buy Now buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: OutlinedButton(
                                onPressed: () =>
                                    _handleAddToCart(product, selectedVariant),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: _accentOrange,
                                  backgroundColor: Colors.white,
                                  side: const BorderSide(
                                    color: _accentOrange,
                                    width: 1.3,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                ),
                                child: const Text(
                                  'Add to Cart',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: FilledButton(
                                onPressed: _buyNowInProgress
                                    ? null
                                    : () => _handleBuyNow(
                                        product,
                                        selectedVariant,
                                      ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: _accentOrange,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                ),
                                child: _buyNowInProgress
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Buy Now',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Delivery & Return + Ask A Question
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () => _showInfoSheet(
                                'Delivery & Return',
                                '${product.deliveryInformation.deliveryText}\n\n${product.deliveryInformation.trustedText}',
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.local_shipping_outlined,
                                    size: 16,
                                    color: Color(0xFF444444),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Delivery & Return',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            InkWell(
                              onTap: () => context.pushNamed('help-support'),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.help_outline_rounded,
                                    size: 16,
                                    color: Color(0xFF444444),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Ask A Question',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Metadata list
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _MetaIconRow(
                              icon: Icons.access_time_rounded,
                              label: 'Estimated Delivery: ',
                              value: product.estimatedDelivery,
                            ),
                            const SizedBox(height: 6),
                            _MetaIconRow(
                              icon: Icons.remove_red_eye_outlined,
                              label: '${product.viewingCount} ',
                              value: 'people viewing this product right now!',
                            ),
                            const SizedBox(height: 8),
                            _MetaTextRow(label: 'SKU : ', value: activeSku),
                            const SizedBox(height: 6),
                            _MetaTextRow(
                              label: 'Categories: ',
                              value: product.categories.join(', '),
                            ),
                            const SizedBox(height: 6),
                            _MetaTextRow(
                              label: 'Tag: ',
                              value: product.tags.join(', '),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Guaranteed safe checkout box
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: _GuaranteedCheckoutBox(),
                      ),
                      const SizedBox(height: 20),

                      // Get it today section
                      _GetItTodaySection(info: product.deliveryInformation),
                      const SizedBox(height: 24),

                      // You'll love this too carousel
                      YoullLoveThisTooSection(
                        products: product.recommendedProducts,
                      ),
                      const SizedBox(height: 24),

                      // Description / Specifications Tabs
                      _DescriptionSpecsTabs(
                        product: product,
                        activeTabIndex: _activeTabIndex,
                        onTabChanged: (i) =>
                            setState(() => _activeTabIndex = i),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TopHeader extends StatelessWidget {
  final String title;

  const _TopHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFECECEC)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ),
          const SizedBox(width: 38),
        ],
      ),
    );
  }
}

class _ProductGallerySection extends StatelessWidget {
  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onSelectImage;

  const _ProductGallerySection({
    required this.images,
    required this.selectedIndex,
    required this.onSelectImage,
  });

  @override
  Widget build(BuildContext context) {
    final safeIndex = images.isEmpty
        ? 0
        : selectedIndex.clamp(0, images.length - 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 1.05,
              child: Container(
                color: const Color(0xFFF4EDE4),
                child: images.isEmpty
                    ? const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 48,
                          color: Colors.grey,
                        ),
                      )
                    : Image.asset(
                        images[safeIndex],
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 64,
                            color: Color(0xFFEE631F),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
        if (images.isNotEmpty) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 62,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final selected = index == safeIndex;
                return GestureDetector(
                  onTap: () => onSelectImage(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 72,
                    height: 62,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFFEE631F)
                            : const Color(0xFFE5E5E5),
                        width: selected ? 2 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        images[index],
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: const Color(0xFFF4EDE4),
                          child: const Icon(Icons.image_outlined, size: 22),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _WishlistButton extends StatelessWidget {
  final ProductDetail product;

  const _WishlistButton({required this.product});

  @override
  Widget build(BuildContext context) {
    const accentOrange = Color(0xFFEE631F);

    return BlocBuilder<WishlistBloc, WishlistState>(
      builder: (context, state) {
        final isWishlisted = state.items.any(
          (item) => item.productId == product.id,
        );
        return GestureDetector(
          onTap: () {
            if (isWishlisted) {
              context.read<WishlistBloc>().add(
                RemoveWishlistItem('wish_${product.id}'),
              );
            } else {
              context.read<WishlistBloc>().add(
                AddWishlistItem(
                  WishlistItem(
                    id: 'wish_${product.id}',
                    productId: product.id,
                    name: product.name,
                    image: product.images.isNotEmpty ? product.images.first : '',
                    price: product.price,
                    originalPrice: product.originalPrice,
                    category: product.categoryTitle,
                  ),
                ),
              );
            }
          },
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFECECEC)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              isWishlisted ? Icons.favorite : Icons.favorite_border,
              size: 19,
              color: accentOrange,
            ),
          ),
        );
      },
    );
  }
}

class _MetaIconRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetaIconRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: const Color(0xFF444444)),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF333333)),
              children: [
                TextSpan(
                  text: label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: value,
                  style: const TextStyle(color: Color(0xFF666666)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MetaTextRow extends StatelessWidget {
  final String label;
  final String value;

  const _MetaTextRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 12.5, color: Color(0xFF333333)),
        children: [
          TextSpan(
            text: label,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(color: Color(0xFF666666)),
          ),
        ],
      ),
    );
  }
}

class _GuaranteedCheckoutBox extends StatelessWidget {
  const _GuaranteedCheckoutBox();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.fromLTRB(12, 18, 12, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE5E5E5)),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceEvenly,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: const [
              _PaymentBadge(label: 'G Pay', color: Color(0xFF4285F4)),
              _PaymentBadge(label: 'UPI', color: Color(0xFF5F6368)),
              _PaymentBadge(label: 'RuPay', color: Color(0xFF1A237E)),
              _PaymentBadge(label: 'AMEX', color: Color(0xFF006FCF)),
              _PaymentBadge(label: 'MC', color: Color(0xFFEB001B)),
              _PaymentBadge(label: 'VISA', color: Color(0xFF1A1F71)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          color: AppColors.background,
          child: const Text(
            'Guaranteed safe checkout',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E1E1E),
            ),
          ),
        ),
      ],
    );
  }
}

class _PaymentBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _PaymentBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

class _GetItTodaySection extends StatelessWidget {
  final DeliveryInformation info;

  const _GetItTodaySection({required this.info});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Get it today',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 14),
          _BenefitRow(
            icon: Icons.local_shipping_outlined,
            title: 'Free shipping',
            subtitle: info.deliveryText,
          ),
          const SizedBox(height: 14),
          _BenefitRow(
            icon: Icons.support_agent_outlined,
            title: 'Support everyday',
            subtitle: info.returnText,
          ),
          const SizedBox(height: 14),
          _BenefitRow(
            icon: Icons.inventory_2_outlined,
            title: '180 Day Returns',
            subtitle: info.trustedText,
          ),
        ],
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _BenefitRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 28, color: const Color(0xFF333333)),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.35,
                  color: Color(0xFF666666),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DescriptionSpecsTabs extends StatelessWidget {
  final ProductDetail product;
  final int activeTabIndex;
  final ValueChanged<int> onTabChanged;

  const _DescriptionSpecsTabs({
    required this.product,
    required this.activeTabIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final info = product.productInformation;
    final aboutPoints = product.aboutPoints.isNotEmpty
        ? product.aboutPoints
        : [
            'Crafted from pure heavy-gauge brass for durability and daily worship.',
            'Includes all essential pooja items for a complete aarti experience.',
            'Easy to clean with a long-lasting golden finish.',
          ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _TabButton(
                label: 'Description',
                selected: activeTabIndex == 0,
                onTap: () => onTabChanged(0),
              ),
              const SizedBox(width: 24),
              _TabButton(
                label: 'Specifications',
                selected: activeTabIndex == 1,
                onTap: () => onTabChanged(1),
              ),
            ],
          ),
          const Divider(height: 1, color: Color(0xFFE0E0E0)),
          const SizedBox(height: 16),
          if (activeTabIndex == 0) ...[
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.description,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: Color(0xFF555555),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'About This Products',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 8),
            ...aboutPoints.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '•  ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF555555),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        point,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: Color(0xFF555555),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            const Text(
              'Specifications',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 10),
            _SpecRow(label: 'Material', value: info.material),
            _SpecRow(label: 'Finish', value: info.finish),
            _SpecRow(label: 'Dimensions', value: info.diameter),
            _SpecRow(label: 'Usage', value: info.usage),
            _SpecRow(label: 'Weight', value: info.weight),
            _SpecRow(label: 'Packaging', value: info.packaging),
          ],
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected
                    ? const Color(0xFF1E1E1E)
                    : const Color(0xFF8A8A8A),
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 2.5,
            width: selected ? 82 : 0,
            color: const Color(0xFF1E1E1E),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;

  const _SpecRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF555555),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
