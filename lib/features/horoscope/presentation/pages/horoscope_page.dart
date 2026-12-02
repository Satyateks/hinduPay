import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../domain/entities/horoscope.dart';
import '../bloc/horoscope_bloc.dart';
import '../bloc/horoscope_event.dart';
import '../bloc/horoscope_state.dart';
import '../widgets/consult_astrologer_banner.dart';
import '../widgets/cosmic_summary_card.dart';
import '../widgets/horoscope_product_card.dart';
import '../widgets/horoscope_search_header.dart';
import '../widgets/horoscope_section_block.dart';
import '../widgets/horoscope_timeframe_tabs.dart';
import '../widgets/zodiac_sign_selector.dart';

class HoroscopePage extends StatefulWidget {
  const HoroscopePage({super.key});

  @override
  State<HoroscopePage> createState() => _HoroscopePageState();
}

class _HoroscopePageState extends State<HoroscopePage> {
  final TextEditingController _searchController = TextEditingController();
  late final stt.SpeechToText _speech;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      await _speech.initialize(
        onStatus: (_) {
          if (mounted) {
            setState(() => _isListening = _speech.isListening);
          }
        },
        onError: (error) {
          debugPrint('Horoscope speech error: $error');
        },
      );
    } catch (_) {
      // Speech recognition may be unavailable in tests or unsupported platforms.
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    try {
      if (_speech.isListening) {
        await _speech.stop();
        return;
      }
      final available = await _speech.initialize();
      if (!available) return;

      await _speech.listen(
        localeId: 'en_IN',
        onResult: (result) {
          if (!mounted) return;
          final words = result.recognizedWords;
          setState(() {
            _searchController.value = TextEditingValue(
              text: words,
              selection: TextSelection.collapsed(offset: words.length),
            );
          });
          context.read<HoroscopeBloc>().add(SearchHoroscope(words));
        },
      );
    } catch (_) {
      // Ignore speech failures gracefully.
    }
  }

  void _openAstrologers() {
    context.go('/main/astrologers');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            height: 245,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.45, 0.85, 1.0],
                colors: [
                  Color(0xFFC178F6),
                  Color(0xFFDFB5FC),
                  Color(0xFFF7ECFE),
                  Colors.white,
                ],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, _, _) {
                    return HoroscopeSearchHeader(
                      controller: _searchController,
                      isListening: _isListening,
                      onChanged: (query) {
                        context.read<HoroscopeBloc>().add(
                          SearchHoroscope(query),
                        );
                      },
                      onMicTap: _toggleListening,
                      onClearTap: () {
                        _searchController.clear();
                        context.read<HoroscopeBloc>().add(
                          const SearchHoroscope(''),
                        );
                      },
                      onProfileTap: () => context.push('/main/profile'),
                    );
                  },
                ),
                BlocBuilder<HoroscopeBloc, HoroscopeState>(
                  buildWhen: (prev, curr) =>
                      prev.zodiacSigns != curr.zodiacSigns ||
                      prev.selectedZodiacId != curr.selectedZodiacId ||
                      prev.searchQuery != curr.searchQuery,
                  builder: (context, state) {
                    if (state.zodiacSigns.isEmpty) {
                      return const SizedBox(height: 78);
                    }
                    return ZodiacSignSelector(
                      signs: state.filteredZodiacSigns,
                      selectedZodiacId: state.selectedZodiacId,
                      onSignSelected: (zodiacId) {
                        context.read<HoroscopeBloc>().add(
                          SelectZodiacSign(zodiacId),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 10),
                BlocBuilder<HoroscopeBloc, HoroscopeState>(
                  buildWhen: (prev, curr) =>
                      prev.selectedTimeframe != curr.selectedTimeframe,
                  builder: (context, state) {
                    return HoroscopeTimeframeTabs(
                      selectedTimeframe: state.selectedTimeframe,
                      onSelected: (timeframe) {
                        context.read<HoroscopeBloc>().add(
                          SelectHoroscopeTimeframe(timeframe),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: BlocBuilder<HoroscopeBloc, HoroscopeState>(
                    builder: (context, state) {
                      if ((state.status == HoroscopeStatus.loading ||
                              state.status == HoroscopeStatus.initial) &&
                          state.reading == null) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF9333EA),
                          ),
                        );
                      }

                      if (state.status == HoroscopeStatus.failure &&
                          state.reading == null) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.error_outline_rounded,
                                  size: 42,
                                  color: Color(0xFF9333EA),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  state.errorMessage ??
                                      'Unable to load horoscope reading',
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 14),
                                ElevatedButton(
                                  onPressed: () => context
                                      .read<HoroscopeBloc>()
                                      .add(const LoadHoroscope()),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF9333EA),
                                    minimumSize: const Size(120, 40),
                                  ),
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final reading = state.reading;
                      if (reading == null) {
                        return const SizedBox.shrink();
                      }

                      final categories = state.filteredCategories;

                      return RefreshIndicator(
                        color: const Color(0xFF9333EA),
                        onRefresh: () async {
                          context.read<HoroscopeBloc>().add(
                            LoadHoroscope(
                              zodiacId: state.selectedZodiacId,
                              timeframe: state.selectedTimeframe,
                            ),
                          );
                        },
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          padding: const EdgeInsets.only(bottom: 112),
                          children: [
                            CosmicSummaryCard(reading: reading),
                            const SizedBox(height: 18),
                            HoroscopeSectionBlock(
                              section: reading.overview,
                              showTitle: false,
                              onFavoriteTap: (productId) {
                                context.read<HoroscopeBloc>().add(
                                  ToggleRemedyFavorite(productId),
                                );
                              },
                              onProductTap: (product) =>
                                  _openRemedySheet(context, product),
                            ),
                            const SizedBox(height: 22),
                            if (categories.isEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 16,
                                ),
                                child: Center(
                                  child: Text(
                                    'No horoscope sections match "${state.searchQuery}"',
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: Color(0xFF6B6B6B),
                                    ),
                                  ),
                                ),
                              )
                            else
                              ..._buildCategorySlivers(context, categories),
                            const SizedBox(height: 22),
                            ConsultAstrologerBanner(
                              onConsultTap: _openAstrologers,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategorySlivers(
    BuildContext context,
    List<HoroscopeSection> categories,
  ) {
    final widgets = <Widget>[];
    for (var i = 0; i < categories.length; i++) {
      final section = categories[i];
      widgets.add(
        HoroscopeSectionBlock(
          section: section,
          showTitle: true,
          onFavoriteTap: (productId) {
            context.read<HoroscopeBloc>().add(ToggleRemedyFavorite(productId));
          },
          onProductTap: (product) => _openRemedySheet(context, product),
        ),
      );
      if (i == 0 && categories.length > 1) {
        widgets.add(const SizedBox(height: 20));
        widgets.add(
          ConsultAstrologerBanner(onConsultTap: _openAstrologers),
        );
      }
      if (i < categories.length - 1) {
        widgets.add(const SizedBox(height: 22));
      }
    }
    return widgets;
  }

  void _openRemedySheet(
    BuildContext context,
    HoroscopeRemedyProduct product,
  ) {
    showRemedyQuickBuySheet(context, product: product);
  }
}
