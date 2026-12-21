import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomePalette {
  HomePalette._();

  static const Color pageBackground = Color(0xFFFFFAF5);
  static const Color saffronPrimary = Color(0xFFE86A24);
  static const Color saffronDark = Color(0xFFD65A16);
  static const Color heroTop = Color(0xFFF37D43);
  static const Color heroMid = Color(0xFFF79F6B);
  static const Color heroBottom = Color(0xFFFFFAF5);
  static const Color cardBorder = Color(0xFFF2E6DC);
  static const Color chipCream = Color(0xFFFBF1E7);
  static const Color shopCardBg = Color(0xFFF5E9D6);
  static const Color darkCosmicStart = Color(0xFF0A061A);
  static const Color darkCosmicEnd = Color(0xFF171033);
  static const Color maroonCta = Color(0xFF6B1810);
  static const Color textDark = Color(0xFF1F1A17);
  static const Color textMuted = Color(0xFF7B726C);
}

String formatIndianRupees(double amount, {bool showDecimals = false}) {
  final formatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: showDecimals ? 2 : 0,
  );
  return formatter.format(amount);
}

class HomeSectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback? onActionTap;

  const HomeSectionHeader({
    super.key,
    required this.title,
    this.actionText = 'View All',
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: HomePalette.textDark,
                letterSpacing: -0.2,
              ),
            ),
          ),
          if (onActionTap != null)
            InkWell(
              onTap: onActionTap,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionText,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: HomePalette.saffronPrimary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: HomePalette.saffronPrimary,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class HomeFavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const HomeFavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 15,
          color: isFavorite ? const Color(0xFFE53935) : HomePalette.textDark,
        ),
      ),
    );
  }
}

class HomeRatingRow extends StatelessWidget {
  final double rating;
  final String reviewCountLabel;

  const HomeRatingRow({
    super.key,
    required this.rating,
    required this.reviewCountLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star_rounded,
          size: 15,
          color: Color(0xFFFF8C24),
        ),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: HomePalette.textDark,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          '($reviewCountLabel)',
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: HomePalette.textMuted,
          ),
        ),
      ],
    );
  }
}

class HomePrimaryPillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double height;

  const HomePrimaryPillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.height = 34,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: HomePalette.saffronPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
