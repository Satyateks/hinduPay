import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/astrologer.dart';
import '../bloc/astrologer_bloc.dart';
import '../bloc/astrologer_event.dart';
import '../bloc/astrologer_state.dart';
import '../widgets/astrologer_card.dart';
import '../widgets/consultation_action_sheet.dart';

class AstrologerProfilePage extends StatelessWidget {
  final String astrologerId;
  final Astrologer? initialAstrologer;

  const AstrologerProfilePage({
    super.key,
    required this.astrologerId,
    this.initialAstrologer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF5EF),
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<AstrologerBloc, AstrologerState>(
          builder: (context, state) {
            final astrologer = _resolveAstrologer(state);

            if (astrologer == null &&state.status == AstrologerStatus.loading) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFFF36B21)));
            }

            if (astrologer == null) {
              return Column(
                children: [
                  _ProfileHeader(
                    isFavorite: false,
                    onBackTap: () => _handleBack(context),
                    onFavoriteTap: null,
                    onShareTap: null,
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        state.errorMessage ?? 'Astrologer profile not found',
                        style: const TextStyle(color: Color(0xFF424242)),
                      ),
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: [
                _ProfileHeader(
                  isFavorite: astrologer.isFavorite,
                  onBackTap: () => _handleBack(context),
                  onFavoriteTap: () {
                    context.read<AstrologerBloc>().add(ToggleFavoriteAstrologer(astrologer.id));
                  },
                  onShareTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(backgroundColor: const Color(0xFFE65100),
                        content: Text('Sharing ${astrologer.name}\'s astrology profile'),
                      ),
                    );
                  },
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AstrologerCard(
                          astrologer: astrologer,
                          showFavoriteButton: false,
                          onCallTap: () => showConsultationActionSheet(
                            context,
                            astrologer: astrologer,
                            isCall: true,
                          ),
                          onChatTap: () => showConsultationActionSheet(
                            context,
                            astrologer: astrologer,
                            isCall: false,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 11,horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFF0E8DF),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 8,offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF424242),
                              ),
                              children: [
                                const TextSpan(text: 'Booked '),
                                TextSpan(
                                  text: '${astrologer.monthlyBookings}+',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1E1E1E),
                                  ),
                                ),
                                const TextSpan(text: ' times this month'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        ...astrologer.bioParagraphs.map(
                          (paragraph) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Text(paragraph,
                              style: const TextStyle(
                                fontSize: 13.5,height: 1.5,
                                color: Color(0xFF2B2B2B),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Astrologer? _resolveAstrologer(AstrologerState state) {
    final inList = state.astrologers.where((a) => a.id == astrologerId);
    if (inList.isNotEmpty) return inList.first;
    if (state.selectedAstrologer?.id == astrologerId) {
      return state.selectedAstrologer;
    }
    return initialAstrologer;
  }

  void _handleBack(BuildContext context) {
    if (context.canPop()) context.pop();
    else context.go('/main/astrologers');
  }
}

class _ProfileHeader extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onBackTap;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onShareTap;

  const _ProfileHeader({
    required this.isFavorite,
    required this.onBackTap,
    required this.onFavoriteTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: onBackTap,
            icon: const Icon(size: 20,
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text('Profile',
                style: TextStyle(fontSize: 17.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E1E1E),
                ),
              ),
            ),
          ),
          _HeaderCircleButton(icon: isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            iconColor: isFavorite
                ? const Color(0xFFF36B21)
                : const Color(0xFF2B2B2B),
            onTap: onFavoriteTap,
          ),
          const SizedBox(width: 8),
          _HeaderCircleButton(
            icon: Icons.share_outlined,
            iconColor: const Color(0xFF2B2B2B),
            onTap: onShareTap,
          ),
        ],
      ),
    );
  }
}

class _HeaderCircleButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const _HeaderCircleButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: const Color(0xFFEDE4DA), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 19, color: iconColor),
      ),
    );
  }
}
