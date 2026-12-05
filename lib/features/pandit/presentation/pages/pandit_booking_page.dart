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

  static const Color _accent = Color(0xFFFF6B00);
  static const Color _dark = Color(0xFF1E1E1E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ---- Address header ----
            _AddressHeader(onBack: () => Navigator.of(context).maybePop()),

            // ---- Scrollable body ----
            Expanded(
              child: BlocBuilder<PanditBloc, PanditState>(
                builder: (context, state) {
                  if (state.dateOptions.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(color: _accent),
                    );
                  }
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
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
                          onSelected: (mode) => context.read<PanditBloc>().add(
                            SelectServiceModeEvent(mode),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Select Date
                        const Text(
                          'Select Date',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _dark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _DateChipRow(
                          dates: state.dateOptions,
                          selectedIndex: state.selectedDateIndex,
                          onSelected: (i) => context.read<PanditBloc>().add(
                            SelectBookingDateEvent(i),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Select Time
                        const Text(
                          'Select Time',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _dark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _TimeSlotGrid(
                          slots: state.timeSlots,
                          selectedId: state.selectedTimeSlotId,
                          onSelected: (id) => context.read<PanditBloc>().add(
                            SelectTimeSlotEvent(id),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Include Samagri toggle
                        Center(
                          child: Switch(
                            value: state.includeSamagri,
                            activeThumbColor: const Color(0xFF4CAF50),
                            onChanged: (_) => context.read<PanditBloc>().add(
                              const ToggleIncludeSamagriEvent(),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Payment mode
                        const Text(
                          'Select your preferred Payment Mode',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _dark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _PaymentModeSection(
                          selected: state.paymentMode,
                          onSelected: (m) => context.read<PanditBloc>().add(
                            SelectPaymentModeEvent(m),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ---- Bottom bar ----
            BlocBuilder<PanditBloc, PanditState>(
              builder: (context, state) {
                return _BottomBar(
                  total: state.totalPayable,
                  onPlaceOrder: () {
                    // Navigate to cart page with booking data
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
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
      child: Container(          decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.14, 0.30, 1.0],
            colors: [
              Color(0xFFF36B21),Color(0xFFF79458),
              Color(0xFFFFF5EA),Color(0xFFFFFDF9),
            ],
          ),
        ),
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
                        color: Color(0xFF1E1E1E),
                      ),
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
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE0E0E0)),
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
                  color: isSelected
                      ? const Color(0xFF1E1E1E)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  mode.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : const Color(0xFF616161),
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
// Date Chip Row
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
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final d = dates[index];
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () => onSelected(index),
            child: Container(
              width: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFF6B00)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: isSelected
                    ? null
                    : Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    d.dayNumber,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF1E1E1E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    d.weekdayShort,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF757575),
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

// ===========================================================================
// Time Slot Grid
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
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: slots.map((slot) {
        final isSelected = slot.id == selectedId;
        final isAvailable = slot.isAvailable;

        return GestureDetector(
          onTap: isAvailable ? () => onSelected(slot.id) : null,
          child: Container(
            width: (MediaQuery.of(context).size.width - 32 - 20) / 3,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFFF6B00) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFFF6B00)
                    : isAvailable
                    ? const Color(0xFFE0E0E0)
                    : const Color(0xFFF0F0F0),
              ),
            ),
            child: Text(
              slot.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? Colors.white
                    : isAvailable
                    ? const Color(0xFF1E1E1E)
                    : const Color(0xFFBDBDBD),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ===========================================================================
// Payment Mode Section
// ===========================================================================
class _PaymentModeSection extends StatelessWidget {
  final PanditPaymentMode selected;
  final ValueChanged<PanditPaymentMode> onSelected;

  const _PaymentModeSection({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: PanditPaymentMode.values.map((mode) {
        final isSelected = mode == selected;
        return GestureDetector(
          onTap: () => onSelected(mode),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFFF6B00)
                    : const Color(0xFFE0E0E0),
              ),
            ),
            child: Row(
              children: [
                Text(
                  mode.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF1E1E1E)
                        : const Color(0xFF757575),
                  ),
                ),
                const Spacer(),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected
                      ? const Color(0xFFFF6B00)
                      : const Color(0xFFBDBDBD),
                  size: 20,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ===========================================================================
// Bottom Bar  (₹ price on left, Place Order on right)
// ===========================================================================
class _BottomBar extends StatelessWidget {
  final int total;
  final VoidCallback onPlaceOrder;

  const _BottomBar({required this.total, required this.onPlaceOrder});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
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
        child: Row(
          children: [
            // Price badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFE65100),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '₹$total',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Place Order button
            Expanded(
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: onPlaceOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B00),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Place Order',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

