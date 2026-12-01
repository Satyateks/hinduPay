import '../../domain/entities/pandit.dart';

enum PanditStatus { initial, loading, loaded, failure, booking, booked }

class PanditState {
  final PanditStatus status;

  // Listing
  final List<PanditPoojaService> services;
  final List<Pandit> pandits;
  final List<String> poojaCategories;
  final String selectedFilter;

  // Booking flow
  final PanditPoojaService? selectedService;
  final List<PanditDateOption> dateOptions;
  final int selectedDateIndex;
  final List<PanditTimeSlot> timeSlots;
  final String? selectedTimeSlotId;
  final PanditServiceMode serviceMode;
  final PanditPaymentMode paymentMode;
  final bool includeSamagri;

  // Cart / Samagri
  final List<SamagriItem> samagriCatalog;
  final List<SamagriItem> recommendedSamagri;
  final List<SelectedSamagriItem> cartItems;

  // Result
  final PanditBookingConfirmation? confirmation;
  final String? message;

  const PanditState({
    this.status = PanditStatus.initial,
    this.services = const [],
    this.pandits = const [],
    this.poojaCategories = const ['All'],
    this.selectedFilter = 'All',
    this.selectedService,
    this.dateOptions = const [],
    this.selectedDateIndex = 0,
    this.timeSlots = const [],
    this.selectedTimeSlotId,
    this.serviceMode = PanditServiceMode.pickUp,
    this.paymentMode = PanditPaymentMode.cash,
    this.includeSamagri = true,
    this.samagriCatalog = const [],
    this.recommendedSamagri = const [],
    this.cartItems = const [],
    this.confirmation,
    this.message,
  });

  // ---- Computed bill summary ----

  int get servicePrice => selectedService?.price ?? 0;
  int get serviceOriginalPrice => selectedService?.originalPrice ?? 0;

  int get samagriTotal =>
      cartItems.fold<int>(0, (sum, item) => sum + item.lineTotal);
  int get samagriOriginalTotal =>
      cartItems.fold<int>(0, (sum, item) => sum + item.lineOriginalTotal);

  int get itemTotal => servicePrice + samagriTotal;
  int get itemOriginalTotal => serviceOriginalPrice + samagriOriginalTotal;

  int get platformCharge => 21;
  int get deliveryCharge => 30;

  /// Platform + delivery charges are waived.
  int get totalPayable => itemTotal;
  int get totalOriginal =>
      itemOriginalTotal + platformCharge + deliveryCharge;
  int get totalSavings => (totalOriginal - totalPayable).clamp(0, totalOriginal);

  PanditState copyWith({
    PanditStatus? status,
    List<PanditPoojaService>? services,
    List<Pandit>? pandits,
    List<String>? poojaCategories,
    String? selectedFilter,
    PanditPoojaService? selectedService,
    List<PanditDateOption>? dateOptions,
    int? selectedDateIndex,
    List<PanditTimeSlot>? timeSlots,
    String? selectedTimeSlotId,
    PanditServiceMode? serviceMode,
    PanditPaymentMode? paymentMode,
    bool? includeSamagri,
    List<SamagriItem>? samagriCatalog,
    List<SamagriItem>? recommendedSamagri,
    List<SelectedSamagriItem>? cartItems,
    PanditBookingConfirmation? confirmation,
    String? message,
    bool clearMessage = false,
  }) {
    return PanditState(
      status: status ?? this.status,
      services: services ?? this.services,
      pandits: pandits ?? this.pandits,
      poojaCategories: poojaCategories ?? this.poojaCategories,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      selectedService: selectedService ?? this.selectedService,
      dateOptions: dateOptions ?? this.dateOptions,
      selectedDateIndex: selectedDateIndex ?? this.selectedDateIndex,
      timeSlots: timeSlots ?? this.timeSlots,
      selectedTimeSlotId: selectedTimeSlotId ?? this.selectedTimeSlotId,
      serviceMode: serviceMode ?? this.serviceMode,
      paymentMode: paymentMode ?? this.paymentMode,
      includeSamagri: includeSamagri ?? this.includeSamagri,
      samagriCatalog: samagriCatalog ?? this.samagriCatalog,
      recommendedSamagri: recommendedSamagri ?? this.recommendedSamagri,
      cartItems: cartItems ?? this.cartItems,
      confirmation: confirmation ?? this.confirmation,
      message: clearMessage ? null : (message ?? this.message),
    );
  }
}
