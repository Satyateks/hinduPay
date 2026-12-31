import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_img.dart';
import '../../domain/entities/home_data.dart';
import 'home_common_widgets.dart';

class ShopCategoriesSection extends StatelessWidget {
  final List<HomeShopCategory> categories;

  const ShopCategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Shop',
          onActionTap: () => context.go('/main/store'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tileWidth = (constraints.maxWidth - 20) / 3;
              final aspectRatio = (tileWidth / 122).clamp(0.75, 0.95);

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: aspectRatio,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return InkWell(
                    onTap: () => context.go(category.route),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
                      decoration: BoxDecoration(
                        color: HomePalette.shopCardBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFEDD9BF),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            category.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: HomePalette.textDark,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                category.image,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => const Icon(
                                  Icons.shopping_bag_rounded,
                                  size: 32,
                                  color: HomePalette.saffronPrimary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class BestsellersSection extends StatefulWidget {
  final List<HomeProduct> products;

  const BestsellersSection({super.key, required this.products});

  @override
  State<BestsellersSection> createState() => _BestsellersSectionState();
}

class _BestsellersSectionState extends State<BestsellersSection> {
  final Set<String> _favoriteIds = {};
  final Map<String, int> _cartCounts = {};

  @override
  void initState() {
    super.initState();
    for (final p in widget.products) {
      if (p.isFavorite) _favoriteIds.add(p.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();

    final cardWidth =
        (MediaQuery.sizeOf(context).width * 0.44).clamp(158.0, 196.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Bestsellers',
          onActionTap: () => context.go('/main/store'),
        ),
        SizedBox(
          height: 224,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: widget.products.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = widget.products[index];
              final isFav = _favoriteIds.contains(product.id);
              final cartCount = _cartCounts[product.id] ?? 0;

              return InkWell(
                onTap: () => context.go('/main/store'),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: cardWidth,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: HomePalette.cardBorder),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 112,
                            width: double.infinity,
                            color: const Color(0xFFFBF6F0),
                            child: Image.asset(
                              product.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.spa_rounded,
                                size: 38,
                                color: HomePalette.saffronPrimary,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: HomeFavoriteButton(
                              isFavorite: isFav,
                              onTap: () {
                                setState(() {
                                  if (isFav) {
                                    _favoriteIds.remove(product.id);
                                  } else {
                                    _favoriteIds.add(product.id);
                                  }
                                });
                              },
                            ),
                          ),
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _cartCounts[product.id] = cartCount + 1;
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('${product.title} added to cart'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: cartCount > 0
                                      ? HomePalette.saffronPrimary
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.12),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: cartCount > 0
                                    ? Text(
                                        '$cartCount',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.add_rounded,
                                        size: 18,
                                        color: HomePalette.textDark,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    formatIndianRupees(product.price),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: HomePalette.textDark,
                                    ),
                                  ),
                                  if (product.originalPrice >
                                      product.price) ...[
                                    const SizedBox(width: 6),
                                    Text(
                                      formatIndianRupees(product.originalPrice),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: HomePalette.textMuted,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: HomePalette.textDark,
                                  height: 1.25,
                                ),
                              ),
                              const Spacer(),
                              HomeRatingRow(
                                rating: product.rating,
                                reviewCountLabel: product.reviewCountLabel,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class HomeFooterBanner extends StatelessWidget {
  const HomeFooterBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 22, 16, 12),
      height: 108,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFF8EDE0),
            Color(0xFFF3DEC6),
          ],
        ),
        border: Border.all(color: HomePalette.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: 0,
            bottom: 0,
            width: 155,
            child: Opacity(
              opacity: 0.28,
              child: Image.asset(
                AppImg.ramMandirImg,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'Hindu Pay',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF7D6B5D),
                    letterSpacing: -0.3,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Your spiritual journey, all in one place.',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: HomePalette.textMuted,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Made with ♥ for tradition',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFA08C7B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
