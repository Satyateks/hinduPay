import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../domain/entities/horoscope.dart';

class ZodiacSignSelector extends StatelessWidget {
  final List<ZodiacSign> signs;
  final String selectedZodiacId;
  final ValueChanged<String> onSignSelected;

  const ZodiacSignSelector({
    super.key,
    required this.signs,
    required this.selectedZodiacId,
    required this.onSignSelected,
  });

  static const Color _purpleAccent = Color(0xFF9333EA);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 78,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: signs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final sign = signs[index];
          final isSelected = sign.id == selectedZodiacId;

          return GestureDetector(
            onTap: () => onSignSelected(sign.id),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 54,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? _purpleAccent : Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? _purpleAccent
                            : const Color(0xFFEBE2F8),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isSelected
                              ? _purpleAccent.withValues(alpha: 0.28)
                              : Colors.black.withValues(alpha: 0.05),
                          blurRadius: isSelected ? 10 : 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: CustomPaint(
                        size: const Size(22, 22),
                        painter: _ZodiacGlyphPainter(
                          zodiacId: sign.id,
                          color: isSelected ? Colors.white : _purpleAccent,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    sign.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFF1F1235)
                          : const Color(0xFF3E354B),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ZodiacGlyphPainter extends CustomPainter {
  final String zodiacId;
  final Color color;

  const _ZodiacGlyphPainter({
    required this.zodiacId,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    switch (zodiacId) {
      case 'aries':
        final leftHorn = Path()
          ..moveTo(w * 0.5, h * 0.85)
          ..lineTo(w * 0.5, h * 0.36)
          ..cubicTo(w * 0.5, h * 0.14, w * 0.15, h * 0.14, w * 0.16, h * 0.38);
        final rightHorn = Path()
          ..moveTo(w * 0.5, h * 0.36)
          ..cubicTo(w * 0.5, h * 0.14, w * 0.85, h * 0.14, w * 0.84, h * 0.38);
        canvas.drawPath(leftHorn, paint);
        canvas.drawPath(rightHorn, paint);
      case 'taurus':
        canvas.drawCircle(Offset(w * 0.5, h * 0.62), w * 0.23, paint);
        final horns = Path()
          ..moveTo(w * 0.22, h * 0.20)
          ..quadraticBezierTo(w * 0.36, h * 0.40, w * 0.5, h * 0.39)
          ..quadraticBezierTo(w * 0.64, h * 0.40, w * 0.78, h * 0.20);
        canvas.drawPath(horns, paint);
      case 'gemini':
        final top = Path()
          ..moveTo(w * 0.20, h * 0.22)
          ..quadraticBezierTo(w * 0.5, h * 0.32, w * 0.80, h * 0.22);
        final bottom = Path()
          ..moveTo(w * 0.20, h * 0.78)
          ..quadraticBezierTo(w * 0.5, h * 0.68, w * 0.80, h * 0.78);
        canvas.drawPath(top, paint);
        canvas.drawPath(bottom, paint);
        canvas.drawLine(Offset(w * 0.36, h * 0.26), Offset(w * 0.36, h * 0.74), paint);
        canvas.drawLine(Offset(w * 0.64, h * 0.26), Offset(w * 0.64, h * 0.74), paint);
      case 'cancer':
        canvas.drawCircle(Offset(w * 0.30, h * 0.38), w * 0.14, paint);
        canvas.drawCircle(Offset(w * 0.70, h * 0.62), w * 0.14, paint);
        final topArc = Path()
          ..moveTo(w * 0.30, h * 0.24)
          ..quadraticBezierTo(w * 0.68, h * 0.20, w * 0.84, h * 0.42);
        final bottomArc = Path()
          ..moveTo(w * 0.70, h * 0.76)
          ..quadraticBezierTo(w * 0.32, h * 0.80, w * 0.16, h * 0.58);
        canvas.drawPath(topArc, paint);
        canvas.drawPath(bottomArc, paint);
      case 'leo':
        canvas.drawCircle(Offset(w * 0.30, h * 0.56), w * 0.15, paint);
        final loop = Path()
          ..moveTo(w * 0.41, h * 0.45)
          ..cubicTo(w * 0.52, h * 0.16, w * 0.80, h * 0.22, w * 0.72, h * 0.55)
          ..cubicTo(w * 0.66, h * 0.76, w * 0.80, h * 0.84, w * 0.86, h * 0.72);
        canvas.drawPath(loop, paint);
      case 'virgo':
        final path = Path()
          ..moveTo(w * 0.18, h * 0.24)
          ..lineTo(w * 0.18, h * 0.72)
          ..moveTo(w * 0.18, h * 0.34)
          ..quadraticBezierTo(w * 0.36, h * 0.18, w * 0.40, h * 0.42)
          ..lineTo(w * 0.40, h * 0.72)
          ..moveTo(w * 0.40, h * 0.34)
          ..quadraticBezierTo(w * 0.58, h * 0.18, w * 0.62, h * 0.42)
          ..lineTo(w * 0.62, h * 0.72)
          ..cubicTo(w * 0.62, h * 0.86, w * 0.84, h * 0.74, w * 0.80, h * 0.48)
          ..cubicTo(w * 0.77, h * 0.34, w * 0.66, h * 0.48, w * 0.82, h * 0.78);
        canvas.drawPath(path, paint);
      case 'libra':
        canvas.drawLine(Offset(w * 0.16, h * 0.74), Offset(w * 0.84, h * 0.74), paint);
        final topScale = Path()
          ..moveTo(w * 0.16, h * 0.56)
          ..lineTo(w * 0.33, h * 0.56)
          ..arcToPoint(
            Offset(w * 0.67, h * 0.56),
            radius: Radius.circular(w * 0.18),
            clockwise: true,
          )
          ..lineTo(w * 0.84, h * 0.56);
        canvas.drawPath(topScale, paint);
      case 'scorpio':
        final path = Path()
          ..moveTo(w * 0.16, h * 0.26)
          ..lineTo(w * 0.16, h * 0.72)
          ..moveTo(w * 0.16, h * 0.36)
          ..quadraticBezierTo(w * 0.35, h * 0.18, w * 0.40, h * 0.42)
          ..lineTo(w * 0.40, h * 0.72)
          ..moveTo(w * 0.40, h * 0.36)
          ..quadraticBezierTo(w * 0.58, h * 0.18, w * 0.63, h * 0.42)
          ..lineTo(w * 0.63, h * 0.72)
          ..quadraticBezierTo(w * 0.66, h * 0.84, w * 0.82, h * 0.70);
        canvas.drawPath(path, paint);
        canvas.drawLine(Offset(w * 0.74, h * 0.66), Offset(w * 0.84, h * 0.68), paint);
        canvas.drawLine(Offset(w * 0.80, h * 0.78), Offset(w * 0.84, h * 0.68), paint);
      case 'sagittarius':
        canvas.drawLine(Offset(w * 0.22, h * 0.78), Offset(w * 0.78, h * 0.22), paint);
        canvas.drawLine(Offset(w * 0.52, h * 0.22), Offset(w * 0.78, h * 0.22), paint);
        canvas.drawLine(Offset(w * 0.78, h * 0.22), Offset(w * 0.78, h * 0.48), paint);
        canvas.drawLine(Offset(w * 0.28, h * 0.48), Offset(w * 0.52, h * 0.72), paint);
      case 'capricorn':
        final path = Path()
          ..moveTo(w * 0.18, h * 0.26)
          ..lineTo(w * 0.36, h * 0.74)
          ..lineTo(w * 0.54, h * 0.28)
          ..lineTo(w * 0.66, h * 0.70)
          ..cubicTo(w * 0.70, h * 0.84, w * 0.88, h * 0.76, w * 0.82, h * 0.56)
          ..cubicTo(w * 0.76, h * 0.44, w * 0.62, h * 0.54, w * 0.66, h * 0.70);
        canvas.drawPath(path, paint);
      case 'aquarius':
        for (final yOffset in [0.36, 0.64]) {
          final wave = Path()
            ..moveTo(w * 0.14, h * (yOffset + 0.06))
            ..lineTo(w * 0.32, h * (yOffset - 0.08))
            ..lineTo(w * 0.50, h * (yOffset + 0.06))
            ..lineTo(w * 0.68, h * (yOffset - 0.08))
            ..lineTo(w * 0.86, h * (yOffset + 0.06));
          canvas.drawPath(wave, paint);
        }
      case 'pisces':
        final leftArc = Path()
          ..moveTo(w * 0.24, h * 0.20)
          ..quadraticBezierTo(w * 0.46, h * 0.50, w * 0.24, h * 0.80);
        final rightArc = Path()
          ..moveTo(w * 0.76, h * 0.20)
          ..quadraticBezierTo(w * 0.54, h * 0.50, w * 0.76, h * 0.80);
        canvas.drawPath(leftArc, paint);
        canvas.drawPath(rightArc, paint);
        canvas.drawLine(Offset(w * 0.18, h * 0.50), Offset(w * 0.82, h * 0.50), paint);
      default:
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.5),
          math.min(w, h) * 0.3,
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _ZodiacGlyphPainter oldDelegate) {
    return oldDelegate.zodiacId != zodiacId || oldDelegate.color != color;
  }
}
