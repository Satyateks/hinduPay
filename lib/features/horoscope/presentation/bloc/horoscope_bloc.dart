import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/horoscope.dart';
import '../../domain/repositories/horoscope_repository.dart';
import '../../domain/usecases/get_horoscope.dart';
import '../../domain/usecases/get_zodiac_signs.dart';
import 'horoscope_event.dart';
import 'horoscope_state.dart';

class HoroscopeBloc extends Bloc<HoroscopeEvent, HoroscopeState> {
  final GetZodiacSigns getZodiacSigns;
  final GetHoroscope getHoroscope;
  final HoroscopeRepository repository;

  HoroscopeBloc({
    required this.getZodiacSigns,
    required this.getHoroscope,
    required this.repository,
  }) : super(const HoroscopeState()) {
    on<LoadHoroscope>(_onLoadHoroscope);
    on<SelectZodiacSign>(_onSelectZodiacSign);
    on<SelectHoroscopeTimeframe>(_onSelectTimeframe);
    on<SearchHoroscope>(_onSearchHoroscope);
    on<ToggleRemedyFavorite>(_onToggleRemedyFavorite);
  }

  Future<void> _onLoadHoroscope(
    LoadHoroscope event,
    Emitter<HoroscopeState> emit,
  ) async {
    final targetZodiac = event.zodiacId ?? state.selectedZodiacId;
    final targetTimeframe = event.timeframe ?? state.selectedTimeframe;

    emit(
      state.copyWith(
        status: HoroscopeStatus.loading,
        selectedZodiacId: targetZodiac,
        selectedTimeframe: targetTimeframe,
        clearError: true,
      ),
    );

    final signsResult = state.zodiacSigns.isEmpty
        ? await getZodiacSigns()
        : null;

    var signs = state.zodiacSigns;
    if (signsResult != null) {
      signsResult.fold(
        (failure) => emit(
          state.copyWith(
            status: HoroscopeStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (loadedSigns) => signs = loadedSigns,
      );
      if (state.status == HoroscopeStatus.failure) return;
    }

    final readingResult = await getHoroscope(
      zodiacId: targetZodiac,
      timeframe: targetTimeframe,
    );

    readingResult.fold(
      (failure) => emit(
        state.copyWith(
          status: HoroscopeStatus.failure,
          zodiacSigns: signs,
          errorMessage: failure.message,
        ),
      ),
      (reading) => emit(
        state.copyWith(
          status: HoroscopeStatus.loaded,
          zodiacSigns: signs,
          reading: reading,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onSelectZodiacSign(
    SelectZodiacSign event,
    Emitter<HoroscopeState> emit,
  ) async {
    if (event.zodiacId == state.selectedZodiacId && state.reading != null) {
      return;
    }
    emit(state.copyWith(selectedZodiacId: event.zodiacId, clearError: true));
    await _reloadReading(emit, event.zodiacId, state.selectedTimeframe);
  }

  Future<void> _onSelectTimeframe(
    SelectHoroscopeTimeframe event,
    Emitter<HoroscopeState> emit,
  ) async {
    if (event.timeframe == state.selectedTimeframe && state.reading != null) {
      return;
    }
    emit(state.copyWith(selectedTimeframe: event.timeframe, clearError: true));
    await _reloadReading(emit, state.selectedZodiacId, event.timeframe);
  }

  Future<void> _reloadReading(
    Emitter<HoroscopeState> emit,
    String zodiacId,
    HoroscopeTimeframe timeframe,
  ) async {
    final result = await getHoroscope(
      zodiacId: zodiacId,
      timeframe: timeframe,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HoroscopeStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (reading) => emit(
        state.copyWith(
          status: HoroscopeStatus.loaded,
          reading: reading,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onSearchHoroscope(
    SearchHoroscope event,
    Emitter<HoroscopeState> emit,
  ) async {
    final trimmed = event.query.trim().toLowerCase();
    emit(state.copyWith(searchQuery: event.query));

    if (trimmed.isNotEmpty) {
      final exactZodiac = state.zodiacSigns.where(
        (z) => z.name.toLowerCase() == trimmed,
      );
      if (exactZodiac.isNotEmpty &&
          exactZodiac.first.id != state.selectedZodiacId) {
        final targetId = exactZodiac.first.id;
        emit(state.copyWith(selectedZodiacId: targetId));
        await _reloadReading(emit, targetId, state.selectedTimeframe);
      }
    }
  }

  Future<void> _onToggleRemedyFavorite(
    ToggleRemedyFavorite event,
    Emitter<HoroscopeState> emit,
  ) async {
    final current = state.reading;
    if (current == null) return;

    HoroscopeSection updateSection(HoroscopeSection section, bool? forcedValue) {
      final updatedProducts = section.products.map((product) {
        if (product.id != event.productId) return product;
        return product.copyWith(isFavorite: forcedValue ?? !product.isFavorite);
      }).toList();
      return section.copyWith(products: updatedProducts);
    }

    emit(
      state.copyWith(
        reading: current.copyWith(
          overview: updateSection(current.overview, null),
          categories: current.categories
              .map((section) => updateSection(section, null))
              .toList(),
        ),
      ),
    );

    final result = await repository.toggleProductFavorite(event.productId);
    result.fold((_) {}, (isFavorite) {
      final latest = state.reading;
      if (latest == null) return;
      emit(
        state.copyWith(
          reading: latest.copyWith(
            overview: updateSection(latest.overview, isFavorite),
            categories: latest.categories
                .map((section) => updateSection(section, isFavorite))
                .toList(),
          ),
        ),
      );
    });
  }
}
