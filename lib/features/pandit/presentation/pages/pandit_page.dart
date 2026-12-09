import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../../../core/widgets/app_img.dart';
import '../../../astrologer/presentation/bloc/astrologer_bloc.dart';
import '../../../astrologer/presentation/bloc/astrologer_event.dart';
import '../../domain/entities/pandit.dart';
import '../bloc/pandit_bloc.dart';
import '../bloc/pandit_state.dart';
import '../widgets/panditSearchHeader.dart';

class PanditsPage extends StatefulWidget {
  const PanditsPage({super.key});

  @override
  State<PanditsPage> createState() => _PanditsPageState();
}

class _PanditsPageState extends State<PanditsPage> {
  final TextEditingController _searchController = TextEditingController();
  late final stt.SpeechToText _speech;
  bool _isListening = false;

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
          context.read<AstrologerBloc>().add(SearchAstrologers(words));
        },
      );
    } catch (_) {
      // Ignore speech failures gracefully.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.14, 0.30, 1.0],
            colors: [
              Color(0xFFF36B21),
              Color(0xFFF79458),
              Color(0xFFFFF5EA),
              Color(0xFFFFFDF9),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, _, _) {
                  return Panditsearchheader(
                    controller: _searchController,
                    isListening: _isListening,
                    onChanged: (query) {
                      context.read<AstrologerBloc>().add(
                        SearchAstrologers(query),
                      );
                    },
                    onMicTap: _toggleListening,
                    onClearTap: () {
                      _searchController.clear();
                      context.read<AstrologerBloc>().add(
                        const SearchAstrologers(''),
                      );
                    },
                    onProfileTap: () => context.push('/main/profile'),
                  );
                },
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 21, 16, 16),
                child: Text(
                  'Book Pandit Ji',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
              ),
              Expanded(
                child: BlocBuilder<PanditBloc, PanditState>(
                  builder: (context, state) {
                    if (state.status == PanditStatus.loading)
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFFF6B00),
                        ),
                      );
                    if (state.services.isEmpty &&
                        state.status == PanditStatus.loaded)
                      return const Center(
                        child: Text('No Pooja services available'),
                      );

                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 100),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            // crossAxisCount: 2,crossAxisSpacing: 11,
                            // mainAxisSpacing: 14,childAspectRatio: 0.56,
                            crossAxisCount: 2,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 0.72,
                          ),
                      itemCount: state.services.length,
                      itemBuilder: (context, index) {
                        return _PoojaServiceCard(
                          service: state.services[index],
                          onBookNow: () => context.push(
                            '/main/pandits/booking',
                            extra: state.services[index],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ========================================================================
// Pooja Service Card  (matches Image 1 reference)
// ========================================================================

class _PoojaServiceCard extends StatelessWidget {
  final PanditPoojaService service;
  final VoidCallback onBookNow;

  const _PoojaServiceCard({required this.service, required this.onBookNow});
  static const Color _accentOrange = Color(0xFFFF6B00);

  String _getServiceImage(String visualKind) {
    switch (visualKind) {
      case 'rahu_ketu':
        return AppImg.astrologer1Img;
      case 'rudrabhishek':
        return AppImg.astrologerImg;
      case 'satyanarayan':
        return AppImg.panditjiImg;
      case 'saraswati':
        return AppImg.astrologer2Img;
      case 'navgrah':
        return AppImg.astrologer3Img;
      case 'griha_pravesh':
        return AppImg.pandirmanImg;
      default:
        return AppImg.astrologer4Img;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Service image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              height: 151,
              width: double.infinity,
              child: Image.asset(
                _getServiceImage(service.visualKind),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: const Color(0xFFFFF3E0),
                  child: const Icon(
                    Icons.temple_hindu,
                    size: 40,
                    color: _accentOrange,
                  ),
                ),
              ),
            ),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Price + rating row
                Row(
                  children: [
                    Text(
                      _fmt(service.price),
                      style: const TextStyle(
                        fontFamily: 'SF Pro',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.0,
                        letterSpacing: 0,
                        color: Color(0xFF1E1E1E),
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.star, size: 8, color: _accentOrange),
                    Text(
                      service.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontFamily: 'SF Pro',
                        fontSize: 11,
                        fontWeight: FontWeight.w600, // Semibold (590)
                        height: 1.0, // Set to Caption 2 line-height token
                        letterSpacing:
                            0, // Set to Caption 2 letter-spacing token
                      ),
                    ),
                  ],
                ),

                // Original price + review count
                Row(
                  children: [
                    Text(
                      _fmt(service.originalPrice),
                      style: const TextStyle(
                        fontFamily: 'SF Pro',
                        fontSize: 11,
                        fontWeight: FontWeight.w400, // Regular (400)
                        height: 1.0, // Set to Caption 2 line-height token
                        letterSpacing:
                            0, // Set to Caption 2 letter-spacing token
                        color: Color(0xFF9E9E9E),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '(${service.reviewCountLabel})',
                      style: const TextStyle(
                        fontSize: 11,
                        fontFamily: 'SF Pro',
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),

                // Title (2 lines)
                Text(
                  service.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'SF Pro',
                    fontSize: 13, // Footnote
                    fontWeight: FontWeight.w600, // Semibold (590)
                    height: 1.0, // Set to Footnote line-height token
                    letterSpacing: 0, // Set to Footnote letter-spacing token
                  ),
                ),

                // const Spacer(),
                const SizedBox(height: 21),

                // Book Now button
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: ElevatedButton(
                    onPressed: onBookNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accentOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _fmt(int amount) {
    final raw = amount.toString();
    if (raw.length <= 3) return '₹$raw';
    final lastThree = raw.substring(raw.length - 3);
    final rest = raw.substring(0, raw.length - 3);
    final buffer = StringBuffer();
    for (var i = 0; i < rest.length; i++) {
      final posFromRight = rest.length - i;
      buffer.write(rest[i]);
      if (posFromRight > 1 && posFromRight.isOdd) buffer.write(',');
    }
    return '₹$buffer,$lastThree';
  }
}
