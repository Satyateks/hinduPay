import 'package:flutter/material.dart';
import '../../domain/entities/horoscope.dart';

class HoroscopeTimeframeTabs extends StatelessWidget {
  final HoroscopeTimeframe selectedTimeframe;
  final ValueChanged<HoroscopeTimeframe> onSelected;

  const HoroscopeTimeframeTabs({
    super.key,
    required this.selectedTimeframe,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0EAF7), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SizedBox(
        height: 32,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: HoroscopeTimeframe.values.length,
          separatorBuilder: (_, _) => const SizedBox(width: 4),
          itemBuilder: (context, index) {
            final timeframe = HoroscopeTimeframe.values[index];
            final isSelected = timeframe == selectedTimeframe;

            return GestureDetector(
              onTap: () => onSelected(timeframe),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFF1E5FF)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  timeframe.label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF9333EA)
                        : const Color(0xFF2D2A33),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
