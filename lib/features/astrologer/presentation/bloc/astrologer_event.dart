import 'package:equatable/equatable.dart';

abstract class AstrologerEvent extends Equatable {
  const AstrologerEvent();

  @override
  List<Object?> get props => [];
}

class LoadAstrologers extends AstrologerEvent {
  final String? category;
  final String? query;

  const LoadAstrologers({this.category, this.query});

  @override
  List<Object?> get props => [category, query];
}

class SelectAstrologerCategory extends AstrologerEvent {
  final String category;

  const SelectAstrologerCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class SearchAstrologers extends AstrologerEvent {
  final String query;

  const SearchAstrologers(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleFavoriteAstrologer extends AstrologerEvent {
  final String astrologerId;

  const ToggleFavoriteAstrologer(this.astrologerId);

  @override
  List<Object?> get props => [astrologerId];
}

class LoadAstrologerProfile extends AstrologerEvent {
  final String astrologerId;

  const LoadAstrologerProfile(this.astrologerId);

  @override
  List<Object?> get props => [astrologerId];
}
