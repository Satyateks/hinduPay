import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/home_data.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/astrologer_consultation_section.dart';
import '../widgets/bank_accounts_section.dart';
import '../widgets/daily_horoscope_section.dart';
import '../widgets/home_common_widgets.dart';
import '../widgets/home_hero_section.dart';
import '../widgets/home_promo_banner.dart';
import '../widgets/pooja_section.dart';
import '../widgets/seva_daan_section.dart';
import '../widgets/shop_section.dart';
import '../widgets/temple_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeBloc>()..add(const LoadHome()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String _searchQuery = '';

  bool _matches(String text) {
    if (_searchQuery.isEmpty) return true;
    return text.toLowerCase().contains(_searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomePalette.pageBackground,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading ||
              state.status == HomeStatus.initial)
            return const _HomeLoadingView();

          if (state.status == HomeStatus.failure)
            return _HomeErrorView(
              message: state.errorMessage ?? 'Something went wrong',
            );
          final Home? home = state.home;
          if (home == null)
            return const _HomeErrorView(message: 'Home data not available');

          final filteredQuickActions = _searchQuery.isEmpty
              ? home.quickActions
              : home.quickActions.where((a) => _matches(a.title)).toList();

          final filteredAstrologers = _searchQuery.isEmpty
              ? home.astrologers
              : home.astrologers
                    .where(
                      (a) =>
                          _matches(a.name) ||
                          a.specialties.any(_matches) ||
                          _matches(a.languages),
                    )
                    .toList();

          final filteredPoojas = _searchQuery.isEmpty
              ? home.poojas
              : home.poojas
                    .where((p) => _matches(p.name) || _matches(p.subName))
                    .toList();

          final filteredTemples = _searchQuery.isEmpty
              ? home.temples
              : home.temples
                    .where((t) => _matches(t.name) || _matches(t.location))
                    .toList();

          final filteredCauses = _searchQuery.isEmpty
              ? home.causes
              : home.causes
                    .where((c) => _matches(c.title) || _matches(c.category))
                    .toList();

          final filteredShopCategories = _searchQuery.isEmpty
              ? home.shopCategories
              : home.shopCategories.where((c) => _matches(c.title)).toList();

          final filteredBestsellers = _searchQuery.isEmpty
              ? home.bestsellers
              : home.bestsellers.where((p) => _matches(p.title)).toList();

          return RefreshIndicator(
            color: HomePalette.saffronPrimary,
            onRefresh: () async {
              context.read<HomeBloc>().add(const RefreshHome());
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: HomeHeroSection(
                    actions: filteredQuickActions.isNotEmpty
                        ? filteredQuickActions
                        : home.quickActions,
                    onSearchChanged: (value) => setState(
                      () => _searchQuery = value.trim().toLowerCase(),
                    ),
                  ),
                ),
                if (_searchQuery.isEmpty)
                  SliverToBoxAdapter(
                    child: BankAccountsSection(accounts: home.bankAccounts),
                  ),
                if (_searchQuery.isEmpty)
                  SliverToBoxAdapter(
                    child: DailyHoroscopeSection(
                      horoscope: home.dailyHoroscope,
                    ),
                  ),
                SliverToBoxAdapter(
                  child: AstrologerConsultationSection(
                    astrologers: filteredAstrologers,
                  ),
                ),
                SliverToBoxAdapter(child: PoojaSection(poojas: filteredPoojas)),
                SliverToBoxAdapter(
                  child: TempleSection(temples: filteredTemples),
                ),
                if (_searchQuery.isEmpty)
                  SliverToBoxAdapter(
                    child: HomePromoBanner(banner: home.promoBanner),
                  ),
                SliverToBoxAdapter(
                  child: SevaDaanSection(causes: filteredCauses),
                ),
                SliverToBoxAdapter(
                  child: ShopCategoriesSection(
                    categories: filteredShopCategories,
                  ),
                ),
                SliverToBoxAdapter(
                  child: BestsellersSection(products: filteredBestsellers),
                ),
                const SliverToBoxAdapter(child: HomeFooterBanner()),
                const SliverToBoxAdapter(child: SizedBox(height: 108)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HomeLoadingView extends StatelessWidget {
  const _HomeLoadingView();

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Shimmer.fromColors(
      baseColor: const Color(0xFFF3E7DB),
      highlightColor: const Color(0xFFFFFAF5),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, topPadding + 14, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 8,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 14,
                crossAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (_, _) => Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 54,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 124,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  final String message;

  const _HomeErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: HomePalette.saffronPrimary,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: HomePalette.textDark),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<HomeBloc>().add(const LoadHome()),
              style: ElevatedButton.styleFrom(
                backgroundColor: HomePalette.saffronPrimary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
