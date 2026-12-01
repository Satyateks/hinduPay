import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/widgets/app_img.dart';

class ConsultAstrologerBanner extends StatelessWidget {
  final VoidCallback onConsultTap;

  const ConsultAstrologerBanner({
    super.key,
    required this.onConsultTap,
  });

  static const Color _accentOrange = Color(0xFFF36B21);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 108,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEBDCB9), width: 1),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFFCF7EC),
            Color(0xFFF9EBD0),
            Color(0xFFF2D4A0),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD4A054).withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: const _AstrologerBannerBackdropPainter(),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 8,
            child: SizedBox(
              width: 58,
              height: 58,
              child: Image.asset(
                AppImg.diyaImg,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.local_fire_department_rounded,
                  size: 40,
                  color: _accentOrange,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text.rich(
                  const TextSpan(
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                      height: 1.15,
                    ),
                    children: [
                      TextSpan(
                        text: 'Consult an ',
                        style: TextStyle(color: Color(0xFF2D1C12)),
                      ),
                      TextSpan(
                        text: 'Astrologer',
                        style: TextStyle(color: _accentOrange),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'For deeper guidance',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF5D4636),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: onConsultTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accentOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: const Size(0, 30),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Consult Now',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.chevron_right_rounded, size: 16),
                      ],
                    ),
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

class _AstrologerBannerBackdropPainter extends CustomPainter {
  const _AstrologerBannerBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.78, size.height * 0.48);
    final ringPaint = Paint()
      ..color = const Color(0xFFD99B38).withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawCircle(center, 44, ringPaint);
    canvas.drawCircle(center, 31, ringPaint);

    for (var i = 0; i < 12; i++) {
      final angle = (i * math.pi) / 6;
      canvas.drawLine(
        Offset(center.dx + 31 * math.cos(angle), center.dy + 31 * math.sin(angle)),
        Offset(center.dx + 44 * math.cos(angle), center.dy + 44 * math.sin(angle)),
        ringPaint,
      );
    }

    final leafPaint = Paint()..color = const Color(0xFF4C7C38);
    void drawLeaf(Offset pos, double angle, double len) {
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(angle);
      final path = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(len * 0.45, -len * 0.34, len, 0)
        ..quadraticBezierTo(len * 0.45, len * 0.34, 0, 0);
      canvas.drawPath(path, leafPaint);
      canvas.restore();
    }

    drawLeaf(Offset(size.width * 0.62, size.height * 0.94), -0.6, 28);
    drawLeaf(Offset(size.width * 0.68, size.height * 0.96), -0.95, 22);
    drawLeaf(Offset(size.width * 0.92, size.height * 0.08), 2.5, 26);
    drawLeaf(Offset(size.width * 0.96, size.height * 0.85), -2.4, 24);
  }

  @override
  bool shouldRepaint(covariant _AstrologerBannerBackdropPainter oldDelegate) =>
      false;
}
