import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/home_data.dart';
import 'home_common_widgets.dart';

class TempleSection extends StatelessWidget {
  final List<HomeTemple> temples;

  const TempleSection({super.key, required this.temples});

  @override
  Widget build(BuildContext context) {
    if (temples.isEmpty) return const SizedBox.shrink();

    final cardWidth = (MediaQuery.sizeOf(context).width * 0.45).clamp(
      162.0,
      200.0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Direct UPI Temple Seva',
          onActionTap: () => context.push('/donation/templeList'),
        ),
        SizedBox(
          height: 234,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: temples.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final temple = temples[index];

              return InkWell(
                onTap: () => context.go('/main/donation'),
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
                      SizedBox(
                        height: 112,
                        width: double.infinity,
                        child: Image.asset(
                          temple.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: HomePalette.chipCream,
                            child: const Icon(
                              Icons.temple_hindu_rounded,
                              size: 40,
                              color: HomePalette.saffronPrimary,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                temple.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: HomePalette.textDark,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                temple.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: HomePalette.textMuted,
                                ),
                              ),
                              const Spacer(),
                              HomePrimaryPillButton(
                                label: 'Donate Now',
                                height: 32,
                                onTap: () => context.go('/main/donation'),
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
