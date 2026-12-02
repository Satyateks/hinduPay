import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hindu_pay/core/widgets/app_bottom_navigation.dart';
import 'package:hindu_pay/features/horoscope/data/datasources/horoscope_remote_datasource.dart';
import 'package:hindu_pay/features/horoscope/data/repositories/horoscope_repository_impl.dart';
import 'package:hindu_pay/features/horoscope/domain/entities/horoscope.dart';
import 'package:hindu_pay/features/horoscope/domain/usecases/get_horoscope.dart';
import 'package:hindu_pay/features/horoscope/domain/usecases/get_zodiac_signs.dart';
import 'package:hindu_pay/features/horoscope/presentation/bloc/horoscope_bloc.dart';
import 'package:hindu_pay/features/horoscope/presentation/bloc/horoscope_event.dart';
import 'package:hindu_pay/features/horoscope/presentation/bloc/horoscope_state.dart';
import 'package:hindu_pay/features/horoscope/presentation/pages/horoscope_page.dart';
import 'package:hindu_pay/main_shall.dart';

HoroscopeBloc _createTestBloc() {
  final dataSource = HoroscopeRemoteDataSourceImpl();
  final repository = HoroscopeRepositoryImpl(remoteDataSource: dataSource);
  return HoroscopeBloc(
    getZodiacSigns: GetZodiacSigns(repository: repository),
    getHoroscope: GetHoroscope(repository: repository),
    repository: repository,
  );
}

void main() {
  group('Horoscope module', () {
    test('MainShell shows bottom bar on horoscope routes', () {
      expect(MainShell.shouldShowBottomBar('/main/horoscope'), isTrue);
      expect(
        MainShell.shouldShowBottomBar('/main/astrologers/horoscope'),
        isTrue,
      );
    });

    test(
      'HoroscopeBloc loads zodiacs, switches sign/timeframe, and toggles favorite',
      () async {
        final bloc = _createTestBloc();
        bloc.add(const LoadHoroscope());

        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<HoroscopeState>()
                .having((s) => s.status, 'status', HoroscopeStatus.loaded)
                .having((s) => s.zodiacSigns.length, 'zodiac count', 12)
                .having((s) => s.reading?.zodiacId, 'default zodiac', 'aries')
                .having((s) => s.reading?.mood, 'aries mood', 'Nervous')
                .having((s) => s.reading?.luckyNumber, 'aries lucky number', 7),
          ),
        );

        bloc.add(const SelectZodiacSign('taurus'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<HoroscopeState>()
                .having((s) => s.selectedZodiacId, 'selected zodiac', 'taurus')
                .having((s) => s.reading?.zodiacName, 'zodiac name', 'Taurus')
                .having((s) => s.reading?.mood, 'taurus mood', 'Grounded'),
          ),
        );

        bloc.add(const SelectHoroscopeTimeframe(HoroscopeTimeframe.tomorrow));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<HoroscopeState>()
                .having(
                  (s) => s.selectedTimeframe,
                  'timeframe',
                  HoroscopeTimeframe.tomorrow,
                )
                .having((s) => s.reading?.mood, 'tomorrow mood', 'Serene'),
          ),
        );

        bloc.add(const ToggleRemedyFavorite('pyrite_bracelet'));
        await expectLater(
          bloc.stream,
          emitsThrough(
            isA<HoroscopeState>().having(
              (s) => s.reading?.overview.products.first.isFavorite,
              'pyrite favorite',
              isTrue,
            ),
          ),
        );

        await bloc.close();
      },
    );

    testWidgets(
      'HoroscopePage renders reference sections, cosmic card, products, and interactions',
      (tester) async {
        final bloc = _createTestBloc()..add(const LoadHoroscope());

        await tester.pumpWidget(
          MaterialApp(
            home: BlocProvider<HoroscopeBloc>.value(
              value: bloc,
              child: const Scaffold(
                body: HoroscopePage(),
                bottomNavigationBar: _DummyNav(),
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('Aries'), findsOneWidget);
        expect(find.text('Taurus'), findsOneWidget);
        expect(find.text('Yesterday'), findsOneWidget);
        expect(find.text('Today'), findsOneWidget);
        expect(find.text('Tomorrow'), findsOneWidget);

        expect(find.text('Lucky Colours'), findsOneWidget);
        expect(find.text('Mood'), findsOneWidget);
        expect(find.text('Nervous'), findsOneWidget);
        expect(find.text('Auspicious Timing'), findsOneWidget);
        expect(find.text('01:22 PM - 02:39 PM'), findsOneWidget);
        expect(find.text('Lucky Number'), findsOneWidget);
        expect(find.text('7'), findsOneWidget);

        expect(find.text('Pyrite Bracelet'), findsWidgets);
        expect(find.text('Citrine Pendant'), findsWidgets);
        expect(find.text('Buy Now'), findsWidgets);

        await tester.scrollUntilVisible(
          find.text('Health'),
          300,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('Consult Now'), findsWidgets);

        await tester.scrollUntilVisible(
          find.text('Love'),
          300,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('Love'), findsOneWidget);

        // Switch zodiac sign to Taurus
        await tester.tap(find.text('Taurus'));
        await tester.pumpAndSettle();

        expect(find.text('Grounded'), findsOneWidget);

        // Open quick-buy sheet
        await tester.tap(find.text('Buy Now').first);
        await tester.pumpAndSettle();

        expect(find.textContaining('Buy Now • ₹'), findsOneWidget);

        await bloc.close();
      },
    );
  });
}

class _DummyNav extends StatelessWidget {
  const _DummyNav();

  @override
  Widget build(BuildContext context) {
    return AppBottomNavigation(currentIndex: 1, onTap: (_) {});
  }
}
