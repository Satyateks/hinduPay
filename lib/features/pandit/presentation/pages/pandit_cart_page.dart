import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_img.dart';
import '../../domain/entities/pandit.dart';
import '../bloc/pandit_bloc.dart';
import '../bloc/pandit_event.dart';
import '../bloc/pandit_state.dart';

/// Cart / checkout summary page (matches reference Image 4).
class PanditCartPage extends StatelessWidget {
  final Map<String, dynamic>? bookingData;

  const PanditCartPage({super.key, this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: SafeArea(
        child: Column(
          children: [
            // ---- Address header ----
            _AddressHeader(onBack: () => Navigator.of(context).maybePop()),

            // ---- Savings banner ----
            BlocBuilder<PanditBloc, PanditState>(
              buildWhen: (p, c) => p.totalSavings != c.totalSavings,
              builder: (context, state) {
                if (state.totalSavings <= 0) return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  color: const Color(0xFF4CAF50),
                  child: Text(
                    'Yay! You saved ₹${state.totalSavings} on this order',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),

            // ---- Body ----
            Expanded(
              child: BlocBuilder<PanditBloc, PanditState>(
                builder: (context, state) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: [
                      // Cart items
                      ...state.cartItems.map(
                        (entry) => _CartItemTile(
                          entry: entry,
                          onIncrement: () => context.read<PanditBloc>().add(
                              UpdateSamagriQuantityEvent(
                                  itemId: entry.item.id, delta: 1)),
                          onDecrement: () => context.read<PanditBloc>().add(
                              UpdateSamagriQuantityEvent(
                                  itemId: entry.item.id, delta: -1)),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // You'll love this too
                      if (state.recommendedSamagri.isNotEmpty) ...[
                        const Text(
                          "You'll love this too",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E1E1E),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 220,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.recommendedSamagri.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = state.recommendedSamagri[index];
                              return _RecommendedCard(
                                item: item,
                                onFavoriteTap: () => context
                                    .read<PanditBloc>()
                                    .add(ToggleSamagriFavoriteEvent(item.id)),
                                onAddTap: () => context
                                    .read<PanditBloc>()
                                    .add(UpdateSamagriQuantityEvent(
                                        itemId: item.id, delta: 1)),
                              );
                            },
                          ),
                        ),
                      ],

                      const SizedBox(height: 24),

                      // Bill Summary
                      _BillSummary(state: state),
                    ],
                  );
                },
              ),
            ),

            // ---- Bottom bar ----
            BlocBuilder<PanditBloc, PanditState>(
              builder: (context, state) {
                return _PayNowBar(
                  total: state.totalPayable,
                  onPayNow: () {
                    context.read<PanditBloc>().add(const PlaceBookingEvent());
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Booking confirmed! ₹${state.totalPayable}',
                        ),
                        backgroundColor: const Color(0xFF4CAF50),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// Address Header
// ===========================================================================
class _AddressHeader extends StatelessWidget {
  final VoidCallback onBack;
  const _AddressHeader({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 16, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            onPressed: onBack,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Greater Noida',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '810, NX One, Tower 4, Amrapali Dream Valley',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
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

// ===========================================================================
// Cart Item Tile
// ===========================================================================
class _CartItemTile extends StatelessWidget {
  final SelectedSamagriItem entry;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _CartItemTile({
    required this.entry,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final item = entry.item;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 56,
              height: 56,
              child: _SamagriVisual(visualKind: item.visualKind),
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E1E1E)),
                ),
                const SizedBox(height: 2),
                Text(
                  item.variant,
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      _fmt(item.originalPrice),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9E9E9E),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _fmt(item.price),
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E1E1E)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Quantity controls
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _QtyButton(
                  icon: Icons.remove,
                  color: const Color(0xFFFF6B00),
                  onTap: onDecrement,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '${entry.quantity}',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
                _QtyButton(
                  icon: Icons.add,
                  color: const Color(0xFFFF6B00),
                  onTap: onIncrement,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QtyButton(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 18, color: color),
      ),
    );
  }
}

// ===========================================================================
// Recommended Card  ("You'll love this too")
// ===========================================================================
class _RecommendedCard extends StatelessWidget {
  final SamagriItem item;
  final VoidCallback onFavoriteTap;
  final VoidCallback onAddTap;

  const _RecommendedCard({
    required this.item,
    required this.onFavoriteTap,
    required this.onAddTap,
  });

  static const Color _accent = Color(0xFFFF6B00);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with heart + add button
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 110,
              width: 150,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _SamagriVisual(visualKind: item.visualKind),

                  // Heart
                  Positioned(
                    top: 6,
                    right: 6,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 16,
                          color: item.isFavorite
                              ? _accent
                              : const Color(0xFF757575),
                        ),
                      ),
                    ),
                  ),

                  // Add button
                  Positioned(
                    bottom: 6,
                    right: 6,
                    child: GestureDetector(
                      onTap: onAddTap,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: _accent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add,
                            size: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),

          // Price row
          Row(
            children: [
              Text(
                _fmt(item.price),
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E1E1E)),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                _fmt(item.originalPrice),
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9E9E9E),
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),

          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E1E1E)),
          ),
          const SizedBox(height: 2),

          Row(
            children: [
              const Icon(Icons.star, size: 12, color: _accent),
              const SizedBox(width: 2),
              Text(
                '${item.rating} (${item.reviewCountLabel})',
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF757575)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Bill Summary
// ===========================================================================
class _BillSummary extends StatelessWidget {
  final PanditState state;
  const _BillSummary({required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bill Summary',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E)),
          ),
          const SizedBox(height: 14),
          _billRow(
            'Item Total',
            _fmt(state.itemOriginalTotal),
            _fmt(state.itemTotal),
          ),
          const SizedBox(height: 8),
          _billRowFree('Platform Charge', _fmt(state.platformCharge)),
          const SizedBox(height: 8),
          _billRowFree('Delivery Charge', _fmt(state.deliveryCharge)),
          const Divider(height: 20),
          Row(
            children: [
              const Text(
                'Payable Amount',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E1E1E)),
              ),
              const Spacer(),
              Text(
                '₹ ${state.totalPayable}',
                style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E1E1E)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _billRow(String label, String oldPrice, String newPrice) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF616161))),
        const Spacer(),
        Text(
          oldPrice,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF9E9E9E),
            decoration: TextDecoration.lineThrough,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          newPrice,
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E1E1E)),
        ),
      ],
    );
  }

  Widget _billRowFree(String label, String originalCharge) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF616161))),
        const Spacer(),
        Text(
          originalCharge,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF9E9E9E),
            decoration: TextDecoration.lineThrough,
          ),
        ),
        const SizedBox(width: 6),
        const Text(
          'FREE',
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4CAF50)),
        ),
      ],
    );
  }
}

// ===========================================================================
// Pay Now Bottom Bar
// ===========================================================================
class _PayNowBar extends StatelessWidget {
  final int total;
  final VoidCallback onPayNow;

  const _PayNowBar({required this.total, required this.onPayNow});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: onPayNow,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B00),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Pay Now | ₹$total',
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}

// ===========================================================================
// Samagri Product Visual (custom painter for product thumbnails)
// ===========================================================================
class _SamagriVisual extends StatelessWidget {
  final String visualKind;
  const _SamagriVisual({required this.visualKind});

  @override
  Widget build(BuildContext context) {
    // Try using existing asset images where possible
    final assetPath = _assetForKind(visualKind);
    if (assetPath != null) {
      return Image.asset(
        assetPath,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            CustomPaint(painter: _SamagriPainter(kind: visualKind)),
      );
    }
    return CustomPaint(painter: _SamagriPainter(kind: visualKind));
  }

  String? _assetForKind(String kind) {
    switch (kind) {
      case 'pooja_thali':
      case 'pooja_thali_gold':
        return AppImg.pujaThaliImg;
      default:
        return null;
    }
  }
}

class _SamagriPainter extends CustomPainter {
  final String kind;
  const _SamagriPainter({required this.kind});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Stone background
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFE8DCCC), Color(0xFFF5EBD8), Color(0xFFDBC8A8)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Pedestal
    final peRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.82),
      width: w * 0.8,
      height: h * 0.28,
    );
    canvas.drawOval(
      peRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF6ECDD), Color(0xFFD7BC98)],
        ).createShader(peRect),
    );

    switch (kind) {
      case 'ganesha_murti':
        _drawGanesha(canvas, size);
      case 'rudraksha_bracelet':
        _drawBracelet(canvas, size);
      default:
        _drawGanesha(canvas, size);
    }
  }

  void _drawGanesha(Canvas canvas, Size size) {
    final cx = size.width * 0.5;
    final cy = size.height * 0.48;
    final r = size.width * 0.18;

    // Body
    final bodyRect = Rect.fromCenter(
      center: Offset(cx, cy + r * 0.6),
      width: r * 2.2,
      height: r * 2.5,
    );
    canvas.drawOval(
      bodyRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.3),
          colors: const [Color(0xFFDAB86C), Color(0xFFB8922B), Color(0xFF8C6C14)],
        ).createShader(bodyRect),
    );

    // Head
    final headRect = Rect.fromCenter(
      center: Offset(cx, cy - r * 0.5),
      width: r * 1.8,
      height: r * 1.6,
    );
    canvas.drawOval(
      headRect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.3),
          colors: const [Color(0xFFE8CC7A), Color(0xFFC09E3E), Color(0xFF8C6C14)],
        ).createShader(headRect),
    );

    // Trunk (curved line)
    final trunkPaint = Paint()
      ..color = const Color(0xFFB8922B)
      ..strokeWidth = r * 0.22
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final trunkPath = Path()
      ..moveTo(cx - r * 0.1, cy - r * 0.1)
      ..quadraticBezierTo(cx - r * 0.5, cy + r * 0.3, cx - r * 0.3, cy + r * 0.9);
    canvas.drawPath(trunkPath, trunkPaint);

    // Ears
    canvas.drawCircle(
      Offset(cx - r * 0.9, cy - r * 0.4),
      r * 0.5,
      Paint()..color = const Color(0xFFDAB86C),
    );
    canvas.drawCircle(
      Offset(cx + r * 0.9, cy - r * 0.4),
      r * 0.5,
      Paint()..color = const Color(0xFFDAB86C),
    );

    // Crown dot
    canvas.drawCircle(
      Offset(cx, cy - r * 1.1),
      r * 0.15,
      Paint()..color = const Color(0xFFE53935),
    );
  }

  void _drawBracelet(Canvas canvas, Size size) {
    final cx = size.width * 0.5;
    final cy = size.height * 0.52;
    final rx = size.width * 0.28;
    final ry = size.height * 0.16;
    const beadCount = 14;

    for (var i = 0; i < beadCount; i++) {
      final angle = -math.pi + (i / beadCount) * 2 * math.pi;
      final bx = cx + rx * math.cos(angle);
      final by = cy + ry * math.sin(angle);
      final radius = size.width * 0.05;

      canvas.drawCircle(
        Offset(bx, by),
        radius,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.3, -0.3),
            colors: const [Color(0xFF8B4513), Color(0xFF5D2906), Color(0xFF3E1808)],
          ).createShader(Rect.fromCircle(center: Offset(bx, by), radius: radius)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SamagriPainter oldDelegate) =>
      oldDelegate.kind != kind;
}

// ===========================================================================
// Helpers
// ===========================================================================
String _fmt(int amount) {
  final raw = amount.toString();
  if (raw.length <= 3) return '₹$raw';
  final lastThree = raw.substring(raw.length - 3);
  final rest = raw.substring(0, raw.length - 3);
  final buffer = StringBuffer();
  for (var i = 0; i < rest.length; i++) {
    final posFromRight = rest.length - i;
    buffer.write(rest[i]);
    if (posFromRight > 1 && posFromRight.isOdd) buffer.write(',');
  }
  return '₹$buffer,$lastThree';
}
