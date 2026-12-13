import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/home_data.dart';
import 'home_common_widgets.dart';

class PoojaSection extends StatefulWidget {
  final List<HomePooja> poojas;

  const PoojaSection({super.key, required this.poojas});

  @override
  State<PoojaSection> createState() => _PoojaSectionState();
}

class _PoojaSectionState extends State<PoojaSection> {
  final Set<String> _favoriteIds = {};
  final Map<String, int> _addedCounts = {};

  @override
  void initState() {
    super.initState();
    for (final p in widget.poojas) {
      if (p.isFavorite) _favoriteIds.add(p.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.poojas.isEmpty) return const SizedBox.shrink();

    final cardWidth =
        (MediaQuery.sizeOf(context).width * 0.45).clamp(162.0, 200.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Book Pandit Ji',
          onActionTap: () => context.push('/main/pandits'),
        ),
        SizedBox(
          height: 226,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: widget.poojas.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final pooja = widget.poojas[index];
              final isFav = _favoriteIds.contains(pooja.id);
              final addedCount = _addedCounts[pooja.id] ?? 0;

              return InkWell(
                onTap: () => context.push('/main/pandits'),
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
                        clipBehavior: Clip.none,
                        children: [
                          SizedBox(
                            height: 112,
                            width: double.infinity,
                            child: Image.asset(
                              pooja.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: HomePalette.chipCream,
                                child: const Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 38,
                                  color: HomePalette.saffronPrimary,
                                ),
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
                                    _favoriteIds.remove(pooja.id);
                                  } else {
                                    _favoriteIds.add(pooja.id);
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
                                  _addedCounts[pooja.id] = addedCount + 1;
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${pooja.name} added'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: addedCount > 0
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
                                child: addedCount > 0
                                    ? Text(
                                        '$addedCount',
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
                                    formatIndianRupees(pooja.price),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: HomePalette.textDark,
                                    ),
                                  ),
                                  if (pooja.originalPrice > pooja.price) ...[
                                    const SizedBox(width: 6),
                                    Text(
                                      formatIndianRupees(pooja.originalPrice),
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
                                pooja.name,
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
                                rating: pooja.rating,
                                reviewCountLabel: pooja.reviewCountLabel,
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
