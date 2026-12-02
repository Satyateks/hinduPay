import 'package:equatable/equatable.dart';
import '../../domain/entities/astrologer.dart';

enum AstrologerStatus {initial, loading, loaded, failure}

class AstrologerState extends Equatable {
  final AstrologerStatus status;
  final List<Astrologer> astrologers;
  final List<Astrologer> filteredAstrologers;
  final List<String> categories;
  final String selectedCategory;
  final String searchQuery;
  final Astrologer? selectedAstrologer;
  final String? errorMessage;

  const AstrologerState({
    this.status = AstrologerStatus.initial,
    this.astrologers = const [],
    this.filteredAstrologers = const [],
    this.categories = const [
      'All',
      'Numerology',
      'Nadi',
      'Vedic',
      'Prashana',
      'Palmistry',
      'Tarot',
    ],
    this.selectedCategory = 'All',
    this.searchQuery = '',
    this.selectedAstrologer,
    this.errorMessage,
  });

  AstrologerState copyWith({
    AstrologerStatus? status,
    List<Astrologer>? astrologers,
    List<Astrologer>? filteredAstrologers,
    List<String>? categories,
    String? selectedCategory,
    String? searchQuery,
    Astrologer? selectedAstrologer,
    bool clearSelectedAstrologer = false,
    String? errorMessage,
  }) {
    return AstrologerState(
      status: status ?? this.status,
      astrologers: astrologers ?? this.astrologers,
      filteredAstrologers: filteredAstrologers ?? this.filteredAstrologers,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedAstrologer: clearSelectedAstrologer
          ? null
          : (selectedAstrologer ?? this.selectedAstrologer),
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        astrologers,
        filteredAstrologers,
        categories,
        selectedCategory,
        searchQuery,
        selectedAstrologer,
        errorMessage,
      ];
}
