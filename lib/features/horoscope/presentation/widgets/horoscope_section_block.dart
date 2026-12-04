import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/horoscope.dart';
import 'horoscope_product_card.dart';

class HoroscopeSectionBlock extends StatelessWidget {
  final HoroscopeSection section;
  final bool showTitle;
  final ValueChanged<String> onFavoriteTap;
  final ValueChanged<HoroscopeRemedyProduct> onProductTap;

  const HoroscopeSectionBlock({
    super.key,
    required this.section,
    this.showTitle = true,
    required this.onFavoriteTap,
    required this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
    final firstProduct =
        section.products.isNotEmpty ? section.products.first : null;
    final secondProduct =
        section.products.length > 1 ? section.products[1] : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showTitle) ...[
            Text(
              section.title,
              style: const TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            section.prediction,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: Color(0xFF2B2B2B),
            ),
          ),
          const SizedBox(height: 12),
          _RemedyRichText(
            section: section,
            onFirstTap: firstProduct != null
                ? () => onProductTap(firstProduct)
                : null,
            onSecondTap: secondProduct != null
                ? () => onProductTap(secondProduct)
                : null,
          ),
          if (section.products.isNotEmpty) ...[
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (firstProduct != null)
                  Expanded(
                    child: HoroscopeProductCard(
                      product: firstProduct,
                      onFavoriteTap: () => onFavoriteTap(firstProduct.id),
                      onBuyNowTap: () => onProductTap(firstProduct),
                    ),
                  ),
                if (secondProduct != null) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: HoroscopeProductCard(
                      product: secondProduct,
                      onFavoriteTap: () => onFavoriteTap(secondProduct.id),
                      onBuyNowTap: () => onProductTap(secondProduct),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RemedyRichText extends StatefulWidget {
  final HoroscopeSection section;
  final VoidCallback? onFirstTap;
  final VoidCallback? onSecondTap;

  const _RemedyRichText({
    required this.section,
    required this.onFirstTap,
    required this.onSecondTap,
  });

  @override
  State<_RemedyRichText> createState() => _RemedyRichTextState();
}

class _RemedyRichTextState extends State<_RemedyRichText> {
  TapGestureRecognizer? _firstRecognizer;
  TapGestureRecognizer? _secondRecognizer;

  @override
  void initState() {
    super.initState();
    _syncRecognizers();
  }

  @override
  void didUpdateWidget(covariant _RemedyRichText oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncRecognizers();
  }

  void _syncRecognizers() {
    _firstRecognizer?.dispose();
    _secondRecognizer?.dispose();
    _firstRecognizer = widget.onFirstTap == null
        ? null
        : (TapGestureRecognizer()..onTap = widget.onFirstTap);
    _secondRecognizer = widget.onSecondTap == null
        ? null
        : (TapGestureRecognizer()..onTap = widget.onSecondTap);
  }

  @override
  void dispose() {
    _firstRecognizer?.dispose();
    _secondRecognizer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const baseStyle = TextStyle(
      fontSize: 13.5,
      height: 1.48,
      color: Color(0xFF2B2B2B),
    );
    const linkStyle = TextStyle(
      fontSize: 13.5,
      height: 1.48,
      fontWeight: FontWeight.w500,
      color: Color(0xFF1F1F1F),
      decoration: TextDecoration.underline,
    );

    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          TextSpan(text: widget.section.remedyPrefix),
          TextSpan(
            text: widget.section.firstRemedyLabel,
            style: linkStyle,
            recognizer: _firstRecognizer,
          ),
          TextSpan(text: widget.section.remedyMiddle),
          TextSpan(
            text: widget.section.secondRemedyLabel,
            style: linkStyle,
            recognizer: _secondRecognizer,
          ),
          TextSpan(text: widget.section.remedySuffix),
        ],
      ),
    );
  }
}
