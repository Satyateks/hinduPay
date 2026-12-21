import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_img.dart';
import '../../domain/entities/home_data.dart';
import 'home_common_widgets.dart';

class HomeHeroSection extends StatelessWidget {
  final List<HomeQuickAction> actions;
  final ValueChanged<String>? onSearchChanged;

  const HomeHeroSection({
    super.key,
    required this.actions,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            HomePalette.heroTop,
            HomePalette.heroMid,
            Color(0xFFFBE1CC),
            HomePalette.heroBottom,
          ],
          stops: [0.0, 0.34, 0.72, 1.0],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: topPadding + 10),
          // Search Bar + Profile Icon
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.90),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      onChanged: onSearchChanged,
                      textInputAction: TextInputAction.search,
                      style: const TextStyle(
                        fontSize: 14,
                        color: HomePalette.textDark,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: HomePalette.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          size: 20,
                          color: HomePalette.textDark,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Voice search ready'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.mic_none_rounded,
                            size: 20,
                            color: HomePalette.textDark,
                          ),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () => context.push('/main/profile'),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.90),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      size: 22,
                      color: HomePalette.textDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Ornamental mandala-inspired divider curve
          SizedBox(
            height: 18,
            width: double.infinity,
            child: CustomPaint(
              painter: _MandalaGarlandPainter(),
            ),
          ),
          const SizedBox(height: 6),
          // Dynamic 2x4 Quick Actions Grid
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 2, 12, 14),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final itemWidth = (constraints.maxWidth - 24) / 4;
                final aspectRatio = (itemWidth / 86).clamp(0.76, 1.05);

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: actions.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 8,
                    childAspectRatio: aspectRatio,
                  ),
                  itemBuilder: (context, index) {
                    final action = actions[index];
                    return _QuickActionTile(
                      action: action,
                      onTap: () => _handleQuickActionTap(context, action),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleQuickActionTap(BuildContext context, HomeQuickAction action) {
    if (action.route == 'more') {
      _showMoreServicesSheet(context);
      return;
    }
    context.push(action.route);
  }

  void _showMoreServicesSheet(BuildContext context) {
    final extraServices = [
      ('Pooja & Anushthan', AppImg.poojaAnushthanImg, '/main/pooja'),
      ('Book Pandit Ji', AppImg.panditjiImg, '/main/pandits'),
      ('Temple Seva', AppImg.mandirImg, '/main/donation'),
      ('Spiritual Store', AppImg.shoppingImg, '/main/store'),
      ('Daily Horoscope', AppImg.astrologerImg, '/main/horoscope'),
      ('UPI History', AppImg.upiImg, '/upi/history'),
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: HomePalette.pageBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'All Services',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: HomePalette.textDark,
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: extraServices.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (_, index) {
                  final item = extraServices[index];
                  return InkWell(
                    onTap: () {
                      Navigator.pop(sheetContext);
                      context.push(item.$3);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: HomePalette.cardBorder),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            item.$2,
                            width: 34,
                            height: 34,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => const Icon(
                              Icons.apps_rounded,
                              color: HomePalette.saffronPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.$1,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: HomePalette.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final HomeQuickAction action;
  final VoidCallback onTap;

  const _QuickActionTile({required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 54,
            height: 54,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFB54E1B).withValues(alpha: 0.10),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              _resolveAsset(action.icon),
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Icon(
                _resolveFallbackIcon(action.icon),
                color: HomePalette.saffronPrimary,
                size: 26,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            action.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: HomePalette.textDark,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }

  String _resolveAsset(String key) {
    switch (key.toLowerCase()) {
      case 'scan_pay':
        return AppImg.scanPayImg;
      case 'pay_mobile':
        return AppImg.payTransferImg;
      case 'bank_transfer':
        return AppImg.banktransferImg;
      case 'recharge':
        return AppImg.mobileRechargeImg;
      case 'electricity':
        return AppImg.electricityImg;
      case 'cylinder':
        return AppImg.gasCylinderImg;
      case 'wallet':
        return AppImg.upiImg;
      case 'view_more':
        return AppImg.offersImg;
      default:
        return AppImg.scanPayImg;
    }
  }

  IconData _resolveFallbackIcon(String key) {
    switch (key.toLowerCase()) {
      case 'scan_pay':
        return Icons.qr_code_scanner_rounded;
      case 'pay_mobile':
        return Icons.send_to_mobile_rounded;
      case 'bank_transfer':
        return Icons.account_balance_rounded;
      case 'recharge':
        return Icons.phone_android_rounded;
      case 'electricity':
        return Icons.electric_bolt_rounded;
      case 'cylinder':
        return Icons.propane_tank_rounded;
      case 'wallet':
        return Icons.account_balance_wallet_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }
}

class _MandalaGarlandPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    final path = Path();
    const archCount = 8;
    final archWidth = size.width / archCount;

    path.moveTo(0, 4);
    for (int i = 0; i < archCount; i++) {
      final startX = i * archWidth;
      final midX = startX + archWidth / 2;
      final endX = startX + archWidth;
      path.quadraticBezierTo(midX, size.height, endX, 4);
      canvas.drawCircle(Offset(midX, size.height * 0.68), 1.6, paint);
    }
    canvas.drawPath(path, paint);

    // Subtle center lotus dot
    final centerPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.65)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width / 2, math.min(size.height - 2, 12)),
      2.2,
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
