import 'package:equatable/equatable.dart';
import '../../domain/entities/horoscope.dart';

abstract class HoroscopeEvent extends Equatable {
  const HoroscopeEvent();

  @override
  List<Object?> get props => [];
}

class LoadHoroscope extends HoroscopeEvent {
  final String? zodiacId;
  final HoroscopeTimeframe? timeframe;

  const LoadHoroscope({this.zodiacId, this.timeframe});

  @override
  List<Object?> get props => [zodiacId, timeframe];
}

class SelectZodiacSign extends HoroscopeEvent {
  final String zodiacId;

  const SelectZodiacSign(this.zodiacId);

  @override
  List<Object?> get props => [zodiacId];
}

class SelectHoroscopeTimeframe extends HoroscopeEvent {
  final HoroscopeTimeframe timeframe;

  const SelectHoroscopeTimeframe(this.timeframe);

  @override
  List<Object?> get props => [timeframe];
}

class SearchHoroscope extends HoroscopeEvent {
  final String query;

  const SearchHoroscope(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleRemedyFavorite extends HoroscopeEvent {
  final String productId;

  const ToggleRemedyFavorite(this.productId);

  @override
  List<Object?> get props => [productId];
}
