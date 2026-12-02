import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../domain/entities/horoscope.dart';

class HoroscopeProductCard extends StatelessWidget {
  final HoroscopeRemedyProduct product;
  final VoidCallback onFavoriteTap;
  final VoidCallback onBuyNowTap;

  const HoroscopeProductCard({
    super.key,
    required this.product,
    required this.onFavoriteTap,
    required this.onBuyNowTap,
  });

  static const Color _accentOrange = Color(0xFFF36B21);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onBuyNowTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEEE8E1), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  height: 112,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      HoroscopeProductVisual(crystalKind: product.crystalKind),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: GestureDetector(
                          onTap: onFavoriteTap,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.10),
                                  blurRadius: 4,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Icon(
                              product.isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 16,
                              color: product.isFavorite
                                  ? _accentOrange
                                  : const Color(0xFF4B4B4B),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    formatInr(product.price),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                      height: 1.1,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.star_rounded,
                    size: 13.5,
                    color: _accentOrange,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    product.rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF212121),
                    ),
                  ),
                  Text(
                    ' (${product.reviewCount})',
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                formatInr(product.originalPrice),
                style: const TextStyle(
                  fontSize: 10.5,
                  color: Color(0xFF9E9E9E),
                  decoration: TextDecoration.lineThrough,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 33,
                child: ElevatedButton(
                  onPressed: onBuyNowTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _accentOrange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size(0, 33),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'Buy Now',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HoroscopeProductVisual extends StatelessWidget {
  final String crystalKind;

  const HoroscopeProductVisual({super.key, required this.crystalKind});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CrystalProductPainter(crystalKind: crystalKind),
    );
  }
}

class _CrystalProductPainter extends CustomPainter {
  final String crystalKind;

  const _CrystalProductPainter({required this.crystalKind});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Warm sunlit travertine studio background
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFE7D3B8), Color(0xFFF3E4CE), Color(0xFFD9BE9B)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Subtle diagonal sunlight band
    final sunBeam = Path()
      ..moveTo(w * 0.15, 0)
      ..lineTo(w * 0.65, 0)
      ..lineTo(w * 0.35, h)
      ..lineTo(0, h * 0.72)
      ..close();
    canvas.drawPath(
      sunBeam,
      Paint()..color = Colors.white.withValues(alpha: 0.22),
    );

    // Stone pedestal disc
    final pedestalRect = Rect.fromCenter(
      center: Offset(w * 0.50, h * 0.78),
      width: w * 0.84,
      height: h * 0.36,
    );
    canvas.drawOval(
      pedestalRect.shift(const Offset(0, 5)),
      Paint()..color = const Color(0xFF9E7B56).withValues(alpha: 0.32),
    );
    canvas.drawOval(
      pedestalRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF6ECDD), Color(0xFFD7BC98)],
        ).createShader(pedestalRect),
    );

    // Corner botanical leaf accents
    _drawLeaf(canvas, Offset(w * 0.08, h * 0.88), -0.5, w * 0.16);
    _drawLeaf(canvas, Offset(w * 0.90, h * 0.12), 2.5, w * 0.15);

    switch (crystalKind) {
      case 'pyrite_bracelet':
        _drawBeadedBracelet(
          canvas,
          size,
          beadColors: const [
            Color(0xFF9C824C),
            Color(0xFF6B582F),
            Color(0xFFD4BA7A),
          ],
          metallic: true,
        );
      case 'red_jasper_bracelet':
        _drawBeadedBracelet(
          canvas,
          size,
          beadColors: const [
            Color(0xFFB73A26),
            Color(0xFF8C2515),
            Color(0xFFD9614C),
          ],
        );
      case 'seven_chakra_bracelet':
        _drawBeadedBracelet(
          canvas,
          size,
          beadColors: const [
            Color(0xFFD32F2F),
            Color(0xFFF57C00),
            Color(0xFFFBC02D),
            Color(0xFF388E3C),
            Color(0xFF1976D2),
            Color(0xFF303F9F),
            Color(0xFF7B1FA2),
          ],
        );
      case 'rose_quartz_bracelet':
        _drawBeadedBracelet(
          canvas,
          size,
          beadColors: const [
            Color(0xFFF4A8B8),
            Color(0xFFE58298),
            Color(0xFFFFD1DC),
          ],
        );
      case 'citrine_pendant':
        _drawPendant(
          canvas,
          size,
          gemPrimary: const Color(0xFFF59E0B),
          gemHighlight: const Color(0xFFFEF08A),
          gemShadow: const Color(0xFFB45309),
        );
      case 'tiger_eye_pendant':
        _drawPendant(
          canvas,
          size,
          gemPrimary: const Color(0xFF8B4513),
          gemHighlight: const Color(0xFFE6A142),
          gemShadow: const Color(0xFF3E1E08),
          banded: true,
        );
      case 'moonstone_pendant':
        _drawPendant(
          canvas,
          size,
          gemPrimary: const Color(0xFFBAE6FD),
          gemHighlight: Colors.white,
          gemShadow: const Color(0xFF7DD3FC),
        );
      case 'amethyst_tumble':
      default:
        _drawAmethystCluster(canvas, size);
    }
  }

  void _drawLeaf(Canvas canvas, Offset origin, double angle, double len) {
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(angle);
    final leaf = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(len * 0.45, -len * 0.34, len, 0)
      ..quadraticBezierTo(len * 0.45, len * 0.34, 0, 0);
    canvas.drawPath(leaf, Paint()..color = const Color(0xFF4C7C38));
    canvas.restore();
  }

  void _drawBeadedBracelet(
    Canvas canvas,
    Size size, {
    required List<Color> beadColors,
    bool metallic = false,
  }) {
    final cx = size.width * 0.50;
    final cy = size.height * 0.58;
    final rx = size.width * 0.27;
    final ry = size.height * 0.16;
    const beadCount = 16;

    for (var i = 0; i < beadCount; i++) {
      final angle = -math.pi + (i / beadCount) * 2 * math.pi;
      final bx = cx + rx * math.cos(angle);
      final by = cy + ry * math.sin(angle);
      final base = beadColors[i % beadColors.length];
      final radius = (size.width * 0.056) * (0.9 + 0.14 * math.sin(angle));

      canvas.drawCircle(
        Offset(bx, by + 2.5),
        radius,
        Paint()..color = Colors.black.withValues(alpha: 0.18),
      );
      canvas.drawCircle(
        Offset(bx, by),
        radius,
        Paint()
          ..shader =
              RadialGradient(
                center: const Alignment(-0.35, -0.35),
                colors: [
                  metallic
                      ? Colors.white.withValues(alpha: 0.85)
                      : Colors.white70,
                  base,
                  Color.lerp(base, Colors.black, 0.35)!,
                ],
              ).createShader(
                Rect.fromCircle(center: Offset(bx, by), radius: radius),
              ),
      );
    }
  }

  void _drawPendant(
    Canvas canvas,
    Size size, {
    required Color gemPrimary,
    required Color gemHighlight,
    required Color gemShadow,
    bool banded = false,
  }) {
    final cx = size.width * 0.50;
    final cy = size.height * 0.56;

    // Gold chain
    final chainPaint = Paint()
      ..color = const Color(0xFFD4A024)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final chainPath = Path()
      ..moveTo(size.width * 0.30, 0)
      ..quadraticBezierTo(cx, cy - size.height * 0.14, size.width * 0.70, 0);
    canvas.drawPath(chainPath, chainPaint);

    // Bail ring
    canvas.drawCircle(Offset(cx, cy - size.height * 0.16), 3.8, chainPaint);

    // Drop stone
    final stoneRect = Rect.fromCenter(
      center: Offset(cx, cy),
      width: size.width * 0.24,
      height: size.height * 0.30,
    );
    canvas.drawOval(
      stoneRect.shift(const Offset(0, 4)),
      Paint()..color = Colors.black.withValues(alpha: 0.22),
    );
    canvas.drawOval(
      stoneRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.35),
          colors: [gemHighlight, gemPrimary, gemShadow],
        ).createShader(stoneRect),
    );

    if (banded) {
      canvas.drawLine(
        Offset(cx - size.width * 0.08, cy),
        Offset(cx + size.width * 0.08, cy - 3),
        Paint()
          ..color = gemHighlight.withValues(alpha: 0.65)
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  void _drawAmethystCluster(Canvas canvas, Size size) {
    final cx = size.width * 0.50;
    final cy = size.height * 0.56;
    final offsets = [
      const Offset(-18, 4),
      const Offset(0, -6),
      const Offset(18, 5),
      const Offset(-9, 10),
      const Offset(10, 10),
    ];

    for (var i = 0; i < offsets.length; i++) {
      final center = Offset(cx + offsets[i].dx, cy + offsets[i].dy);
      final rect = Rect.fromCenter(center: center, width: 20, height: 16);
      canvas.drawOval(
        rect.shift(const Offset(0, 3)),
        Paint()..color = Colors.black.withValues(alpha: 0.18),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(7)),
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.3, -0.4),
            colors: const [
              Color(0xFFE9D5FF),
              Color(0xFF7E22CE),
              Color(0xFF4C1D95),
            ],
          ).createShader(rect),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CrystalProductPainter oldDelegate) {
    return oldDelegate.crystalKind != crystalKind;
  }
}

Future<void> showRemedyQuickBuySheet(
  BuildContext context, {
  required HoroscopeRemedyProduct product,
}) {
  const accentOrange = Color(0xFFF36B21);

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0D7CE),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 72,
                      height: 72,
                      child: HoroscopeProductVisual(
                        crystalKind: product.crystalKind,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E1E1E),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              formatInr(product.price),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              formatInr(product.originalPrice),
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFF9E9E9E),
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            if (product.discountPercentage > 0) ...[
                              const SizedBox(width: 6),
                              Text(
                                '${product.discountPercentage}% OFF',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2E7D32),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: accentOrange,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '${product.rating.toStringAsFixed(1)} (${product.reviewCount} reviews)',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF616161),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                product.description,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: Color(0xFF3F3F46),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${product.name} (${formatInr(product.price)}) added to your order!',
                        ),
                        backgroundColor: const Color(0xFFE65100),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentOrange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: Text(
                    'Buy Now • ${formatInr(product.price)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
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
}

String formatInr(int amount) {
  final raw = amount.toString();
  if (raw.length <= 3) return '₹$raw';
  final lastThree = raw.substring(raw.length - 3);
  final rest = raw.substring(0, raw.length - 3);
  final buffer = StringBuffer();
  for (var i = 0; i < rest.length; i++) {
    final posFromRight = rest.length - i;
    buffer.write(rest[i]);
    if (posFromRight > 1 && posFromRight.isOdd) {
      buffer.write(',');
    }
  }
  return '₹$buffer,$lastThree';
}
