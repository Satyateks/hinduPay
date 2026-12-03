import 'package:equatable/equatable.dart';
import '../../domain/entities/horoscope.dart';

enum HoroscopeStatus { initial, loading, loaded, failure }

class HoroscopeState extends Equatable {
  final HoroscopeStatus status;
  final List<ZodiacSign> zodiacSigns;
  final String selectedZodiacId;
  final HoroscopeTimeframe selectedTimeframe;
  final String searchQuery;
  final HoroscopeReading? reading;
  final String? errorMessage;

  const HoroscopeState({
    this.status = HoroscopeStatus.initial,
    this.zodiacSigns = const [],
    this.selectedZodiacId = 'aries',
    this.selectedTimeframe = HoroscopeTimeframe.today,
    this.searchQuery = '',
    this.reading,
    this.errorMessage,
  });

  List<ZodiacSign> get filteredZodiacSigns {
    final normalized = searchQuery.trim().toLowerCase();
    if (normalized.isEmpty) return zodiacSigns;
    final matching = zodiacSigns
        .where(
          (sign) =>
              sign.name.toLowerCase().contains(normalized) ||
              sign.element.toLowerCase().contains(normalized),
        )
        .toList();
    return matching.isEmpty ? zodiacSigns : matching;
  }

  List<HoroscopeSection> get filteredCategories {
    final current = reading;
    if (current == null) return const [];
    final normalized = searchQuery.trim().toLowerCase();
    if (normalized.isEmpty) return current.categories;

    final matchesZodiac = zodiacSigns.any(
      (sign) => sign.name.toLowerCase().contains(normalized),
    );
    if (matchesZodiac) return current.categories;

    return current.categories.where((section) {
      return section.title.toLowerCase().contains(normalized) ||
          section.prediction.toLowerCase().contains(normalized) ||
          section.products.any(
            (p) => p.name.toLowerCase().contains(normalized),
          );
    }).toList();
  }

  HoroscopeState copyWith({
    HoroscopeStatus? status,
    List<ZodiacSign>? zodiacSigns,
    String? selectedZodiacId,
    HoroscopeTimeframe? selectedTimeframe,
    String? searchQuery,
    HoroscopeReading? reading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HoroscopeState(
      status: status ?? this.status,
      zodiacSigns: zodiacSigns ?? this.zodiacSigns,
      selectedZodiacId: selectedZodiacId ?? this.selectedZodiacId,
      selectedTimeframe: selectedTimeframe ?? this.selectedTimeframe,
      searchQuery: searchQuery ?? this.searchQuery,
      reading: reading ?? this.reading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        zodiacSigns,
        selectedZodiacId,
        selectedTimeframe,
        searchQuery,
        reading,
        errorMessage,
      ];
}
