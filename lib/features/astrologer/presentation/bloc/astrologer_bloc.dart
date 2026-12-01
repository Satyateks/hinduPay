import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/astrologer.dart';
import '../../domain/repositories/astrologer_repository.dart';
import '../../domain/usecases/get_astrologer_by_id.dart';
import '../../domain/usecases/get_astrologers.dart';
import 'astrologer_event.dart';
import 'astrologer_state.dart';

class AstrologerBloc extends Bloc<AstrologerEvent, AstrologerState> {
  final GetAstrologers getAstrologers;
  final GetAstrologerById getAstrologerById;
  final AstrologerRepository repository;

  AstrologerBloc({
    required this.getAstrologers,
    required this.getAstrologerById,
    required this.repository,
  }) : super(const AstrologerState()) {
    on<LoadAstrologers>(_onLoadAstrologers);
    on<SelectAstrologerCategory>(_onSelectCategory);
    on<SearchAstrologers>(_onSearchAstrologers);
    on<ToggleFavoriteAstrologer>(_onToggleFavorite);
    on<LoadAstrologerProfile>(_onLoadProfile);
  }

  Future<void> _onLoadAstrologers(
    LoadAstrologers event,
    Emitter<AstrologerState> emit,
  ) async {
    emit(state.copyWith(status: AstrologerStatus.loading, errorMessage: null));

    final categoriesResult = await repository.getCategories();
    final astrologersResult = await getAstrologers();

    final categories = categoriesResult.fold(
      (_) => state.categories,
      (loadedCategories) => loadedCategories,
    );

    astrologersResult.fold(
      (failure) => emit(
        state.copyWith(
          status: AstrologerStatus.failure,
          categories: categories,
          errorMessage: failure.message,
        ),
      ),
      (astrologers) {
        final nextCategory = event.category ?? state.selectedCategory;
        final nextQuery = event.query ?? state.searchQuery;
        emit(
          state.copyWith(
            status: AstrologerStatus.loaded,
            astrologers: astrologers,
            filteredAstrologers: _applyFilters(
              astrologers,
              category: nextCategory,
              query: nextQuery,
            ),
            categories: categories,
            selectedCategory: nextCategory,
            searchQuery: nextQuery,
          ),
        );
      },
    );
  }

  void _onSelectCategory(
    SelectAstrologerCategory event,
    Emitter<AstrologerState> emit,
  ) {
    emit(
      state.copyWith(
        selectedCategory: event.category,
        filteredAstrologers: _applyFilters(
          state.astrologers,
          category: event.category,
          query: state.searchQuery,
        ),
      ),
    );
  }

  void _onSearchAstrologers(
    SearchAstrologers event,
    Emitter<AstrologerState> emit,
  ) {
    emit(
      state.copyWith(
        searchQuery: event.query,
        filteredAstrologers: _applyFilters(
          state.astrologers,
          category: state.selectedCategory,
          query: event.query,
        ),
      ),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteAstrologer event,
    Emitter<AstrologerState> emit,
  ) async {
    final result = await repository.toggleFavorite(event.astrologerId);
    result.fold((_) {}, (isFavorite) {
      final updatedAll = state.astrologers
          .map(
            (a) => a.id == event.astrologerId
                ? a.copyWith(isFavorite: isFavorite)
                : a,
          )
          .toList();

      final updatedSelected =
          state.selectedAstrologer?.id == event.astrologerId
          ? state.selectedAstrologer!.copyWith(isFavorite: isFavorite)
          : state.selectedAstrologer;

      emit(
        state.copyWith(
          astrologers: updatedAll,
          filteredAstrologers: _applyFilters(
            updatedAll,
            category: state.selectedCategory,
            query: state.searchQuery,
          ),
          selectedAstrologer: updatedSelected,
        ),
      );
    });
  }

  Future<void> _onLoadProfile(
    LoadAstrologerProfile event,
    Emitter<AstrologerState> emit,
  ) async {
    // Check if already loaded in list for instant display.
    final cached = state.astrologers.where((a) => a.id == event.astrologerId);
    if (cached.isNotEmpty) {
      emit(
        state.copyWith(
          status: AstrologerStatus.loaded,
          selectedAstrologer: cached.first,
        ),
      );
      return;
    }

    emit(state.copyWith(status: AstrologerStatus.loading, errorMessage: null));
    final result = await getAstrologerById(event.astrologerId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AstrologerStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (astrologer) => emit(
        state.copyWith(
          status: AstrologerStatus.loaded,
          selectedAstrologer: astrologer,
        ),
      ),
    );
  }

  List<Astrologer> _applyFilters(
    List<Astrologer> items, {
    required String category,
    required String query,
  }) {
    final normalizedCategory = category.trim().toLowerCase();
    final normalizedQuery = query.trim().toLowerCase();

    return items.where((astrologer) {
      final matchesCategory =
          normalizedCategory.isEmpty ||
          normalizedCategory == 'all' ||
          astrologer.specialties.any(
            (s) => s.toLowerCase() == normalizedCategory,
          );

      final matchesQuery =
          normalizedQuery.isEmpty ||
          astrologer.name.toLowerCase().contains(normalizedQuery) ||
          astrologer.specialties.any(
            (s) => s.toLowerCase().contains(normalizedQuery),
          ) ||
          astrologer.languages.any(
            (l) => l.toLowerCase().contains(normalizedQuery),
          );

      return matchesCategory && matchesQuery;
    }).toList();
  }
}
