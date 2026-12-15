import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/home_data.dart';
import 'home_common_widgets.dart';

class AstrologerConsultationSection extends StatefulWidget {
  final List<HomeAstrologer> astrologers;

  const AstrologerConsultationSection({super.key, required this.astrologers});

  @override
  State<AstrologerConsultationSection> createState() =>
      _AstrologerConsultationSectionState();
}

class _AstrologerConsultationSectionState
    extends State<AstrologerConsultationSection> {
  final Set<String> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    for (final a in widget.astrologers) {
      if (a.isFavorite) _favoriteIds.add(a.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.astrologers.isEmpty) return const SizedBox.shrink();

    final cardWidth = (MediaQuery.sizeOf(context).width * 0.45).clamp(
      162.0,
      200.0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Free Astrologer Consultation',
          onActionTap: () => context.go('/main/astrologers'),
        ),
        SizedBox(
          height: 278,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: widget.astrologers.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = widget.astrologers[index];
              final isFav = _favoriteIds.contains(item.id);

              return InkWell(
                onTap: () =>
                    context.push('/main/astrologers/profile/${item.id}'),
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
                          SizedBox(
                            height: 108,
                            width: double.infinity,
                            child: Image.asset(
                              item.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: HomePalette.chipCream,
                                child: const Icon(
                                  Icons.person_rounded,
                                  size: 40,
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
                                    _favoriteIds.remove(item.id);
                                  } else {
                                    _favoriteIds.add(item.id);
                                  }
                                });
                              },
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
                              Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: HomePalette.textDark,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Wrap(
                                spacing: 5,
                                runSpacing: 4,
                                children: item.specialties
                                    .take(2)
                                    .map(
                                      (tag) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 2.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: HomePalette.chipCream,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          tag,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: HomePalette.textDark,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.languages,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: HomePalette.textMuted,
                                ),
                              ),
                              Text(
                                '${item.experienceYears} yrs exp',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: HomePalette.textMuted,
                                ),
                              ),
                              const SizedBox(height: 4),
                              HomeRatingRow(
                                rating: item.rating,
                                reviewCountLabel: item.reviewCountLabel,
                              ),
                              const Spacer(),
                              HomePrimaryPillButton(
                                label: 'Consult Now',
                                height: 32,
                                onTap: () => context.push(
                                  '/main/astrologers/profile/${item.id}',
                                ),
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
