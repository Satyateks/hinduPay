import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/pandit.dart';
import '../bloc/pandit_bloc.dart';
import '../bloc/pandit_event.dart';
import '../bloc/pandit_state.dart';

/// Booking page — combines Mode of Service, Date, Time, Payment mode.
/// Matches reference images 2 + 3.
class PanditBookingPage extends StatelessWidget {
  final PanditPoojaService service;

  const PanditBookingPage({super.key, required this.service});

  static const Color _accent = Color(0xFFE85D1A);
  static const Color _dark = Color(0xFF1E1E1E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF9),
      body: Column(
        children: [
          // ---- Full-bleed gradient header with safe area padding ----
          _AddressHeader(onBack: () => Navigator.of(context).maybePop()),

          // ---- Scrollable body ----
          Expanded(
            child: BlocBuilder<PanditBloc, PanditState>(
              builder: (context, state) {
                if (state.dateOptions.isEmpty) {
                  return const Center(child: CircularProgressIndicator(color: _accent));
                }
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Mode of Service
                      const Text(
                        'Mode of Service',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _dark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _ModeOfServiceRow(
                        selectedMode: state.serviceMode,
                        onSelected: (mode) => context.read<PanditBloc>().add(SelectServiceModeEvent(mode)),
                      ),

                      const SizedBox(height: 22),

                      // Select Date
                      const Text(
                        'Select Date',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _dark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _DateChipRow(
                        dates: state.dateOptions,
                        selectedIndex: state.selectedDateIndex,
                        onSelected: (i) => context.read<PanditBloc>().add(SelectBookingDateEvent(i)),
                      ),

                      const SizedBox(height: 22),

                      // Select Time
                      const Text(
                        'Select Time',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _dark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _TimeSlotGrid(
                        slots: state.timeSlots,
                        selectedId: state.selectedTimeSlotId,
                        onSelected: (id) => context.read<PanditBloc>().add(SelectTimeSlotEvent(id)),
                      ),

                      const SizedBox(height: 20),

                      // Include Samagri toggle
                      Center(
                        child: Switch(
                          value: state.includeSamagri,
                          activeThumbColor: const Color(0xFF4CAF50),
                          onChanged: (_) => context.read<PanditBloc>().add(const ToggleIncludeSamagriEvent()),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Payment mode
                      const Text(
                        'Select your preferred Payment Mode',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _dark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _PaymentModeSection(
                        selected: state.paymentMode,
                        onSelected: (m) => context.read<PanditBloc>().add(SelectPaymentModeEvent(m)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ---- Bottom Pay Now Bar ----
          BlocBuilder<PanditBloc, PanditState>(
            builder: (context, state) {
              return _BottomBar(
                total: state.totalPayable,
                onPlaceOrder: () {
                  context.push(
                    '/main/pandits/cart',
                    extra: {
                      'service': service,
                      'serviceMode': state.serviceMode,
                      'dateIndex': state.selectedDateIndex,
                      'timeSlotId': state.selectedTimeSlotId,
                      'paymentMode': state.paymentMode,
                      'includeSamagri': state.includeSamagri,
                    },
                  );
                },
              );
            },
          ),
        ],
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
    final topInset = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16, topInset + 10, 16, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.32, 0.72, 1.0],
          colors: [
            Color(0xFFF37226),
            Color(0xFFF89B5B),
            Color(0xFFFEE5D0),
            Color(0xFFFDFBF9),
          ],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Material(
            color: const Color(0xFFF6E7DB),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onBack,
              child: const SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.chevron_left,
                  size: 26,
                  color: Color(0xFF1E1E1E),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Greater Noida',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '810, NX One, Tower 4, Amrapali Dream Valley',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade600,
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

// ===========================================================================
// Mode of Service Row
// ===========================================================================
class _ModeOfServiceRow extends StatelessWidget {
  final PanditServiceMode selectedMode;
  final ValueChanged<PanditServiceMode> onSelected;

  const _ModeOfServiceRow({
    required this.selectedMode,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F4F2),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: PanditServiceMode.values.map((mode) {
          final isSelected = mode == selectedMode;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(mode),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFFF57C20), Color(0xFFE05612)],
                        )
                      : null,
                  color: isSelected ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  mode.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : const Color(0xFF4A4A4A),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ===========================================================================
// Date Chip Row (Recessed Strip + Warm Peach Active Pill)
// ===========================================================================
class _DateChipRow extends StatelessWidget {
  final List<PanditDateOption> dates;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const _DateChipRow({
    required this.dates,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SizedBox(
        height: 58,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: dates.length,
          separatorBuilder: (_, __) => const SizedBox(width: 4),
          itemBuilder: (context, index) {
            final d = dates[index];
            final isSelected = index == selectedIndex;

            return GestureDetector(
              onTap: () => onSelected(index),
              child: Container(
                width: 56,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFF8DFC8)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      d.dayNumber,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? const Color(0xFFE85D1A)
                            : const Color(0xFF2B2B2B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      d.weekdayShort,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? const Color(0xFFE85D1A)
                            : const Color(0xFF4A4A4A),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ===========================================================================
// Time Slot Grid (Soft Pill Buttons + Gradient Selected Pill)
// ===========================================================================
class _TimeSlotGrid extends StatelessWidget {
  final List<PanditTimeSlot> slots;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  const _TimeSlotGrid({
    required this.slots,
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final itemWidth = (MediaQuery.of(context).size.width - 32 - 20) / 3;

    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: slots.map((slot) {
        final isSelected = slot.id == selectedId;
        final isAvailable = slot.isAvailable;

        return GestureDetector(
          onTap: isAvailable ? () => onSelected(slot.id) : null,
          child: Container(
            width: itemWidth,
            padding: const EdgeInsets.symmetric(vertical: 11),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFF57C20), Color(0xFFE05612)],
                    )
                  : null,
              color: isSelected
                  ? null
                  : isAvailable
                      ? const Color(0xFFFAFAFA)
                      : const Color(0xFFFBFBFB),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : isAvailable
                        ? Colors.white.withValues(alpha: 0.9)
                        : const Color(0xFFF3F3F3),
                width: 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFFE05612).withValues(alpha: 0.28),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : isAvailable
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
            ),
            child: Text(
              slot.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? Colors.white
                    : isAvailable
                        ? const Color(0xFF2B2B2B)
                        : const Color(0xFFD2D2D2),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ===========================================================================
// Payment Mode Section (Unified Soft Cream Card with Custom Radio)
// ===========================================================================
class _PaymentModeSection extends StatelessWidget {
  final PanditPaymentMode selected;
  final ValueChanged<PanditPaymentMode> onSelected;

  const _PaymentModeSection({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final modes = PanditPaymentMode.values;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF3ED),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(modes.length, (index) {
          final mode = modes[index];
          final isSelected = mode == selected;
          final isLast = index == modes.length - 1;

          return Column(
            children: [
              InkWell(
                borderRadius: BorderRadius.vertical(
                  top: index == 0 ? const Radius.circular(18) : Radius.zero,
                  bottom: isLast ? const Radius.circular(18) : Radius.zero,
                ),
                onTap: () => onSelected(mode),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      Text(
                        mode.label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF222222),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF1E1E1E)
                                : const Color(0xFF9E9E9E),
                            width: 1.8,
                          ),
                        ),
                        child: isSelected
                            ? Center(
                                child: Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF1E1E1E),
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 18,
                  endIndent: 18,
                  color: Color(0xFFEFE5DC),
                ),
            ],
          );
        }),
      ),
    );
  }
}

// ===========================================================================
// Bottom Bar (Full-width Pill "Pay Now" CTA with Total)
// ===========================================================================
class _BottomBar extends StatelessWidget {
  final int total;
  final VoidCallback onPlaceOrder;

  const _BottomBar({required this.total, required this.onPlaceOrder});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      color: Colors.transparent,
      child: SafeArea(
        top: false,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF57C20), Color(0xFFE05612)],
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE05612).withValues(alpha: 0.30),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: onPlaceOrder,
              child: Center(
                child: Text(
                  'Pay Now  •  ₹$total',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

