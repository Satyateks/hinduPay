import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/pandit.dart';
import '../../domain/repositories/pandit_repository.dart';
import '../../domain/usecases/get_pandits.dart';
import 'pandit_event.dart';
import 'pandit_state.dart';

class PanditBloc extends Bloc<PanditEvent, PanditState> {
  final GetPandits getPandits;
  final GetPoojaServices getPoojaServices;
  final PanditRepository repository;

  PanditBloc({
    required this.getPandits,
    required this.getPoojaServices,
    required this.repository,
  }) : super(const PanditState()) {
    on<LoadPoojaServicesEvent>(_onLoadPoojaServices);
    on<FetchPanditsEvent>(_onFetchPandits);
    on<InitBookingFlowEvent>(_onInitBookingFlow);
    on<SelectServiceModeEvent>(_onSelectServiceMode);
    on<SelectBookingDateEvent>(_onSelectDate);
    on<SelectTimeSlotEvent>(_onSelectTimeSlot);
    on<SelectPaymentModeEvent>(_onSelectPaymentMode);
    on<ToggleIncludeSamagriEvent>(_onToggleIncludeSamagri);
    on<LoadSamagriEvent>(_onLoadSamagri);
    on<UpdateSamagriQuantityEvent>(_onUpdateSamagriQuantity);
    on<ToggleSamagriFavoriteEvent>(_onToggleSamagriFavorite);
    on<PlaceBookingEvent>(_onPlaceBooking);
  }

  // ------------------------------------------------------------------ Listing
  Future<void> _onLoadPoojaServices(
    LoadPoojaServicesEvent event,
    Emitter<PanditState> emit,
  ) async {
    emit(state.copyWith(status: PanditStatus.loading));
    final result = await getPoojaServices();
    result.fold(
      (f) => emit(state.copyWith(status: PanditStatus.failure, message: f.message)),
      (services) => emit(state.copyWith(status: PanditStatus.loaded, services: services)),
    );
  }

  Future<void> _onFetchPandits(
    FetchPanditsEvent event,
    Emitter<PanditState> emit,
  ) async {
    emit(state.copyWith(status: PanditStatus.loading));
    final result = await getPandits(poojaFilter: event.poojaFilter);
    result.fold(
      (f) => emit(state.copyWith(status: PanditStatus.failure, message: f.message)),
      (pandits) => emit(state.copyWith(status: PanditStatus.loaded, pandits: pandits)),
    );
  }

  // -------------------------------------------------------------- Booking flow
  Future<void> _onInitBookingFlow(
    InitBookingFlowEvent event,
    Emitter<PanditState> emit,
  ) async {
    final dates = _generateDateOptions();
    final slots = _generateTimeSlots();

    final samagriResult = await repository.getSamagriCatalog();
    final recommendedResult = await repository.getRecommendedSamagri();

    List<SamagriItem> samagri = [];
    List<SamagriItem> recommended = [];
    samagriResult.fold((_) {}, (items) => samagri = items);
    recommendedResult.fold((_) {}, (items) => recommended = items);

    final cartItems =
        samagri.map((item) => SelectedSamagriItem(item: item, quantity: 2)).toList();

    emit(state.copyWith(
      status: PanditStatus.loaded,
      selectedService: event.service,
      dateOptions: dates,
      selectedDateIndex: 0,
      timeSlots: slots,
      selectedTimeSlotId: null,
      serviceMode: PanditServiceMode.pickUp,
      paymentMode: PanditPaymentMode.cash,
      includeSamagri: true,
      samagriCatalog: samagri,
      recommendedSamagri: recommended,
      cartItems: cartItems,
    ));
  }

  void _onSelectServiceMode(SelectServiceModeEvent event, Emitter<PanditState> emit) {
    emit(state.copyWith(serviceMode: event.mode));
  }

  void _onSelectDate(SelectBookingDateEvent event, Emitter<PanditState> emit) {
    emit(state.copyWith(selectedDateIndex: event.dateIndex));
  }

  void _onSelectTimeSlot(SelectTimeSlotEvent event, Emitter<PanditState> emit) {
    emit(state.copyWith(selectedTimeSlotId: event.slotId));
  }

  void _onSelectPaymentMode(SelectPaymentModeEvent event, Emitter<PanditState> emit) {
    emit(state.copyWith(paymentMode: event.mode));
  }

  void _onToggleIncludeSamagri(ToggleIncludeSamagriEvent event, Emitter<PanditState> emit) {
    emit(state.copyWith(includeSamagri: !state.includeSamagri));
  }

  // ------------------------------------------------------------------- Samagri
  Future<void> _onLoadSamagri(
    LoadSamagriEvent event,
    Emitter<PanditState> emit,
  ) async {
    final service = event.service ?? state.selectedService;
    if (service != null) {
      emit(state.copyWith(selectedService: service));
    }

    final samagriResult = await repository.getSamagriCatalog();
    final recommendedResult = await repository.getRecommendedSamagri();

    List<SamagriItem> samagri = [];
    List<SamagriItem> recommended = [];
    samagriResult.fold((_) {}, (items) => samagri = items);
    recommendedResult.fold((_) {}, (items) => recommended = items);

    final cartItems =
        samagri.map((item) => SelectedSamagriItem(item: item, quantity: 2)).toList();

    emit(state.copyWith(
      status: PanditStatus.loaded,
      samagriCatalog: samagri,
      recommendedSamagri: recommended,
      cartItems: cartItems,
    ));
  }

  void _onUpdateSamagriQuantity(
    UpdateSamagriQuantityEvent event,
    Emitter<PanditState> emit,
  ) {
    final updated = state.cartItems.map((entry) {
      if (entry.item.id != event.itemId) return entry;
      final newQty = (entry.quantity + event.delta).clamp(0, 99);
      return entry.copyWith(quantity: newQty);
    }).where((e) => e.quantity > 0).toList();

    emit(state.copyWith(cartItems: updated));
  }

  Future<void> _onToggleSamagriFavorite(
    ToggleSamagriFavoriteEvent event,
    Emitter<PanditState> emit,
  ) async {
    // Optimistic UI update
    final updatedRecommended = state.recommendedSamagri.map((item) {
      if (item.id != event.itemId) return item;
      return item.copyWith(isFavorite: !item.isFavorite);
    }).toList();
    emit(state.copyWith(recommendedSamagri: updatedRecommended));

    // Persist
    final result = await repository.toggleSamagriFavorite(event.itemId);
    result.fold((_) {}, (isFav) {
      final corrected = state.recommendedSamagri.map((item) {
        if (item.id != event.itemId) return item;
        return item.copyWith(isFavorite: isFav);
      }).toList();
      emit(state.copyWith(recommendedSamagri: corrected));
    });
  }

  // ------------------------------------------------------------ Place booking
  Future<void> _onPlaceBooking(
    PlaceBookingEvent event,
    Emitter<PanditState> emit,
  ) async {
    final service = state.selectedService;
    if (service == null) return;
    if (state.dateOptions.isEmpty) return;

    emit(state.copyWith(status: PanditStatus.booking));

    final date = state.dateOptions[state.selectedDateIndex];
    final timeSlot = state.selectedTimeSlotId != null
        ? state.timeSlots.firstWhere((s) => s.id == state.selectedTimeSlotId).label
        : '9-10 AM';

    final result = await repository.bookPandit(
      panditId: service.panditId,
      poojaName: service.title,
      date: date,
      timeSlot: timeSlot,
      serviceMode: state.serviceMode,
      paymentMode: state.paymentMode,
      address: const PanditAddress(
        city: 'Greater Noida',
        fullAddress: '810, NX One, Tower 4, Amrapali Dream Valley',
      ),
      totalPayable: state.totalPayable,
      totalSavings: state.totalSavings,
    );

    result.fold(
      (f) => emit(state.copyWith(status: PanditStatus.failure, message: f.message)),
      (confirmation) => emit(state.copyWith(
        status: PanditStatus.booked,
        confirmation: confirmation,
      )),
    );
  }

  // ------------------------------------------------------------ Helpers
  List<PanditDateOption> _generateDateOptions() {
    final now = DateTime.now();
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return List.generate(7, (i) {
      final date = now.add(Duration(days: i));
      return PanditDateOption(
        date: date,
        dayNumber: date.day.toString(),
        weekdayShort: weekdays[date.weekday - 1],
      );
    });
  }

  List<PanditTimeSlot> _generateTimeSlots() {
    return const [
      PanditTimeSlot(id: '7_8', label: '7-8 AM', isAvailable: true),
      PanditTimeSlot(id: '8_9', label: '8-9 AM', isAvailable: true),
      PanditTimeSlot(id: '9_10', label: '9-10 AM', isAvailable: true),
      PanditTimeSlot(id: '10_11', label: '10-11 AM', isAvailable: true),
      PanditTimeSlot(id: '11_12', label: '11-12 AM', isAvailable: true),
      PanditTimeSlot(id: '12_1', label: '12-1 PM', isAvailable: true),
      PanditTimeSlot(id: '1_2', label: '1-2 PM', isAvailable: true),
      PanditTimeSlot(id: '2_3', label: '2-3 PM', isAvailable: true),
      PanditTimeSlot(id: '3_4', label: '3-4 PM', isAvailable: false),
      PanditTimeSlot(id: '4_5', label: '4-5 PM', isAvailable: false),
      PanditTimeSlot(id: '5_6', label: '5-6 PM', isAvailable: true),
      PanditTimeSlot(id: '6_7', label: '6-7 PM', isAvailable: true),
      PanditTimeSlot(id: '7_8p', label: '7-8 PM', isAvailable: false),
      PanditTimeSlot(id: '8_9p', label: '8-9 PM', isAvailable: true),
      PanditTimeSlot(id: '9_10p', label: '9-10 PM', isAvailable: true),
    ];
  }
}
