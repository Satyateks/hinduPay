import '../../domain/entities/horoscope.dart';
import '../models/horoscope_model.dart';

abstract class HoroscopeRemoteDataSource {
  Future<List<ZodiacSignModel>> getZodiacSigns();

  Future<HoroscopeReadingModel> getHoroscope({
    required String zodiacId,
    required HoroscopeTimeframe timeframe,
  });

  Future<bool> toggleProductFavorite(String productId);
}

class HoroscopeRemoteDataSourceImpl implements HoroscopeRemoteDataSource {
  final Set<String> _favoriteProductIds = <String>{};

  static const List<Map<String, dynamic>> _zodiacRaw = [
    {
      'id': 'aries',
      'name': 'Aries',
      'symbol': '♈',
      'date_range': 'Mar 21 - Apr 19',
      'element': 'Fire',
    },
    {
      'id': 'taurus',
      'name': 'Taurus',
      'symbol': '♉',
      'date_range': 'Apr 20 - May 20',
      'element': 'Earth',
    },
    {
      'id': 'gemini',
      'name': 'Gemini',
      'symbol': '♊',
      'date_range': 'May 21 - Jun 20',
      'element': 'Air',
    },
    {
      'id': 'cancer',
      'name': 'Cancer',
      'symbol': '♋',
      'date_range': 'Jun 21 - Jul 22',
      'element': 'Water',
    },
    {
      'id': 'leo',
      'name': 'Leo',
      'symbol': '♌',
      'date_range': 'Jul 23 - Aug 22',
      'element': 'Fire',
    },
    {
      'id': 'virgo',
      'name': 'Virgo',
      'symbol': '♍',
      'date_range': 'Aug 23 - Sep 22',
      'element': 'Earth',
    },
    {
      'id': 'libra',
      'name': 'Libra',
      'symbol': '♎',
      'date_range': 'Sep 23 - Oct 22',
      'element': 'Air',
    },
    {
      'id': 'scorpio',
      'name': 'Scorpio',
      'symbol': '♏',
      'date_range': 'Oct 23 - Nov 21',
      'element': 'Water',
    },
    {
      'id': 'sagittarius',
      'name': 'Sagittarius',
      'symbol': '♐',
      'date_range': 'Nov 22 - Dec 21',
      'element': 'Fire',
    },
    {
      'id': 'capricorn',
      'name': 'Capricorn',
      'symbol': '♑',
      'date_range': 'Dec 22 - Jan 19',
      'element': 'Earth',
    },
    {
      'id': 'aquarius',
      'name': 'Aquarius',
      'symbol': '♒',
      'date_range': 'Jan 20 - Feb 18',
      'element': 'Air',
    },
    {
      'id': 'pisces',
      'name': 'Pisces',
      'symbol': '♓',
      'date_range': 'Feb 19 - Mar 20',
      'element': 'Water',
    },
  ];

  static const Map<String, Map<String, dynamic>> _productsCatalog = {
    'pyrite_bracelet': {
      'id': 'pyrite_bracelet',
      'name': 'Pyrite Bracelet',
      'price': 899,
      'original_price': 1299,
      'rating': 4.8,
      'review_count': 120,
      'crystal_kind': 'pyrite_bracelet',
      'description':
          'Energized natural Pyrite stone bracelet known for attracting wealth, clarity, and confident financial decisions.',
    },
    'citrine_pendant': {
      'id': 'citrine_pendant',
      'name': 'Citrine Pendant',
      'price': 1299,
      'original_price': 1699,
      'rating': 4.9,
      'review_count': 350,
      'crystal_kind': 'citrine_pendant',
      'description':
          'Handcrafted golden Citrine pendant that radiates abundance, solar positivity, and steady prosperity.',
    },
    'tiger_eye_pendant': {
      'id': 'tiger_eye_pendant',
      'name': 'Tiger Eye Pendant',
      'price': 1299,
      'original_price': 1599,
      'rating': 4.9,
      'review_count': 210,
      'crystal_kind': 'tiger_eye_pendant',
      'description':
          'Protective Tiger Eye gemstone pendant to boost willpower, focus, and leadership at the workplace.',
    },
    'red_jasper_bracelet': {
      'id': 'red_jasper_bracelet',
      'name': 'Red Jasper Bracelet',
      'price': 1899,
      'original_price': 2499,
      'rating': 4.7,
      'review_count': 150,
      'crystal_kind': 'red_jasper_bracelet',
      'description':
          'Grounding Red Jasper beaded bracelet that fuels endurance, determination, and steady career momentum.',
    },
    'seven_chakra_bracelet': {
      'id': 'seven_chakra_bracelet',
      'name': '7 Chakra Bracelet',
      'price': 1299,
      'original_price': 1699,
      'rating': 4.8,
      'review_count': 180,
      'crystal_kind': 'seven_chakra_bracelet',
      'description':
          'Authentic seven-stone alignment bracelet designed to harmonize subtle energy centers and promote holistic wellness.',
    },
    'amethyst_tumble': {
      'id': 'amethyst_tumble',
      'name': 'Amethyst Tumble',
      'price': 1099,
      'original_price': 1499,
      'rating': 4.6,
      'review_count': 240,
      'crystal_kind': 'amethyst_tumble',
      'description':
          'Polished deep violet Amethyst healing crystals that calm the mind, ease stress, and encourage restful sleep.',
    },
    'moonstone_pendant': {
      'id': 'moonstone_pendant',
      'name': 'Moonstone Pendant',
      'price': 1299,
      'original_price': 1799,
      'rating': 4.9,
      'review_count': 110,
      'crystal_kind': 'moonstone_pendant',
      'description':
          'Luminous Rainbow Moonstone pendant that nurtures emotional intuition, harmony, and heartfelt bonds.',
    },
    'rose_quartz_bracelet': {
      'id': 'rose_quartz_bracelet',
      'name': 'Rose Quartz Bracelet',
      'price': 1699,
      'original_price': 2199,
      'rating': 4.8,
      'review_count': 320,
      'crystal_kind': 'rose_quartz_bracelet',
      'description':
          'Soft pink Rose Quartz crystal bracelet revered as the stone of unconditional love, compassion, and warmth.',
    },
  };

  static const Map<String, _ZodiacProfile> _profiles = {
    'aries': _ZodiacProfile(
      moods: ['Thoughtful', 'Nervous', 'Optimistic', 'Driven', 'Bold', 'Transformative'],
      timings: [
        '10:15 AM - 11:30 AM',
        '01:22 PM - 02:39 PM',
        '03:40 PM - 04:55 PM',
        '09:00 AM - 11:15 AM',
        '11:30 AM - 01:00 PM',
        '07:15 AM - 09:00 AM',
      ],
      numbers: [3, 7, 9, 5, 1, 9],
      colors: [0xFFE040FB, 0xFF4F6BF6],
      careerFocus:
          'You may find that today you get a once-in-a-lifetime opportunity for a job that is very appealing to you. It may be quite lucrative for your career loyalty, so you may need to relocate for this position. Don\'t shy away from taking it, as it will be successful for you in the end.',
      healthFocus:
          'Beware of some skin infections today, as problems with the skin are indicated for you. Use natural skin care brands to avoid skin damage and drink plenty of water. Everybody needs hydration and rest throughout the day. This will not only help your skin remain healthy but will give you a healthy hydrated glow as well.',
      financeFocus:
          'Today your disposable income will go towards gadgets and electronic goods. These may or may not be necessities. Make sure you can afford what you are buying and you are not destabilising your budget. Choose carefully as you will be sorely disappointed if your purchase breaks down tomorrow. Don\'t live beyond your financial means.',
      loveFocus:
          'This is a day to live light in the care of your partner. You can feel free to allow them to pamper you as you deserve it and they\'re loving doing it for you. Make the most of days like these where it seems like all you both have is time and energy for each other.',
    ),
    'taurus': _ZodiacProfile(
      moods: ['Calm', 'Grounded', 'Serene', 'Patient', 'Steady', 'Prosperous'],
      timings: [
        '09:40 AM - 10:55 AM',
        '11:10 AM - 12:35 PM',
        '04:10 PM - 05:25 PM',
        '08:30 AM - 10:15 AM',
        '02:00 PM - 03:45 PM',
        '06:45 AM - 08:20 AM',
      ],
      numbers: [6, 4, 2, 6, 8, 5],
      colors: [0xFF22C55E, 0xFFF59E0B],
      careerFocus:
          'Steady effort pays off in long-pending projects. A senior mentor notices your eye for quality and entrusts you with a high-visibility responsibility that strengthens your standing.',
      healthFocus:
          'Pay gentle attention to throat and neck posture, especially during long desk hours. Warm herbal infusions and light evening stretching keep your energy balanced.',
      financeFocus:
          'A practical review of recurring subscriptions frees up welcome savings. Avoid impulse luxury buys and channel extra funds into stable, long-term assets.',
      loveFocus:
          'Warmth and shared comfort define your relationships now. An unhurried meal or heartfelt conversation brings quiet reassurance to both you and your partner.',
    ),
    'gemini': _ZodiacProfile(
      moods: ['Curious', 'Expressive', 'Witty', 'Inspired', 'Social', 'Dynamic'],
      timings: [
        '11:05 AM - 12:15 PM',
        '02:15 PM - 03:30 PM',
        '05:00 PM - 06:15 PM',
        '10:00 AM - 11:45 AM',
        '01:15 PM - 02:50 PM',
        '08:00 AM - 09:40 AM',
      ],
      numbers: [5, 5, 8, 3, 5, 7],
      colors: [0xFFFACC15, 0xFF38BDF8],
      careerFocus:
          'Communication is your strongest asset. Pitching an idea or collaborating across teams opens up a promising avenue that highlights your adaptability.',
      healthFocus:
          'Mental overstimulation can lead to restless sleep if you stay glued to screens late. Take short mindful breathing breaks between tasks to stay fresh.',
      financeFocus:
          'Small digital purchases can add up quickly. Track everyday spends carefully today and double-check terms before signing up for new services.',
      loveFocus:
          'Playful banter sparks new closeness. Sharing an interesting book, plan, or spontaneous outing keeps your connection vibrant and joyful.',
    ),
    'cancer': _ZodiacProfile(
      moods: ['Reflective', 'Nurturing', 'Intuitive', 'Peaceful', 'Devoted', 'Harmonious'],
      timings: [
        '08:20 AM - 09:35 AM',
        '12:40 PM - 01:55 PM',
        '06:15 PM - 07:30 PM',
        '07:45 AM - 09:30 AM',
        '04:30 PM - 06:00 PM',
        '05:50 AM - 07:30 AM',
      ],
      numbers: [2, 2, 7, 9, 2, 6],
      colors: [0xFF60A5FA, 0xFFC084FC],
      careerFocus:
          'Your emotional intelligence helps defuse workplace tension. Trust your instincts when navigating team dynamics, as subtle cues reveal the best path forward.',
      healthFocus:
          'Digestive comfort improves with home-cooked warm meals and unhurried hydration. Prioritize emotional calm and avoid absorbing others\' stress.',
      financeFocus:
          'Home and family expenses may take center stage. Prioritizing essentials ensures peace of mind while leaving room for a thoughtful family treat.',
      loveFocus:
          'Deep emotional resonance strengthens family and romantic ties. Expressing gratitude openly creates a safe, affectionate space for loved ones.',
    ),
    'leo': _ZodiacProfile(
      moods: ['Confident', 'Radiant', 'Generous', 'Charismatic', 'Creative', 'Victorious'],
      timings: [
        '09:00 AM - 10:20 AM',
        '01:05 PM - 02:20 PM',
        '03:30 PM - 04:45 PM',
        '11:00 AM - 12:45 PM',
        '09:30 AM - 11:15 AM',
        '06:30 AM - 08:15 AM',
      ],
      numbers: [1, 1, 4, 8, 1, 3],
      colors: [0xFFF97316, 0xFFEAB308],
      careerFocus:
          'Step forward and take the lead on an initiative others hesitate to own. Your natural warmth and decisive clarity rally support from key stakeholders.',
      healthFocus:
          'Channel excess vitality into brisk outdoor movement or morning Surya Namaskar. Stay mindful of posture and keep your heart rate balanced.',
      financeFocus:
          'Generosity is admirable, yet balance gifting with long-term goals. A creative side effort shows early signs of rewarding growth.',
      loveFocus:
          'Romance glows brightly when you share sincere appreciation. Plan a memorable evening that celebrates your partner\'s efforts.',
    ),
    'virgo': _ZodiacProfile(
      moods: ['Focused', 'Analytical', 'Composed', 'Methodical', 'Clear', 'Refined'],
      timings: [
        '10:30 AM - 11:45 AM',
        '03:10 PM - 04:25 PM',
        '05:45 PM - 07:00 PM',
        '08:15 AM - 10:00 AM',
        '12:30 PM - 02:15 PM',
        '07:00 AM - 08:45 AM',
      ],
      numbers: [4, 5, 6, 4, 9, 8],
      colors: [0xFF10B981, 0xFF6366F1],
      careerFocus:
          'Precision sets you apart today. Tidying workflows and spotting overlooked details saves your team hours and earns genuine appreciation.',
      healthFocus:
          'Keep digestion and routine steady with timely meals. Gentle evening walks help quiet an overly active mind.',
      financeFocus:
          'Reviewing budgets and comparing options brings immediate clarity. Smart research before any purchase protects your savings.',
      loveFocus:
          'Thoughtful gestures speak louder than grand promises. Helping your partner with an everyday task deepens mutual trust.',
    ),
    'libra': _ZodiacProfile(
      moods: ['Balanced', 'Charming', 'Diplomatic', 'Artistic', 'Gracious', 'Aligned'],
      timings: [
        '11:20 AM - 12:35 PM',
        '02:45 PM - 04:00 PM',
        '05:15 PM - 06:30 PM',
        '10:30 AM - 12:00 PM',
        '03:00 PM - 04:30 PM',
        '07:30 AM - 09:15 AM',
      ],
      numbers: [6, 6, 3, 7, 6, 9],
      colors: [0xFFEC4899, 0xFF8B5CF6],
      careerFocus:
          'Partnerships and negotiations flow smoothly when you bridge differing viewpoints. Collaborative design or client work shines.',
      healthFocus:
          'Hydration and gentle lumbar stretches restore equilibrium. Surround yourself with calming music and uncluttered spaces.',
      financeFocus:
          'Shared financial plans benefit from transparent discussion. Avoid splitting attention across too many discretionary purchases.',
      loveFocus:
          'Harmony returns naturally to close bonds. A shared cultural outing or heartfelt appreciation rekindles romance.',
    ),
    'scorpio': _ZodiacProfile(
      moods: ['Intense', 'Focused', 'Perceptive', 'Resilient', 'Magnetic', 'Empowered'],
      timings: [
        '09:50 AM - 11:05 AM',
        '04:05 PM - 05:20 PM',
        '06:45 PM - 08:00 PM',
        '01:00 PM - 02:45 PM',
        '10:15 AM - 12:00 PM',
        '06:00 AM - 07:45 AM',
      ],
      numbers: [9, 8, 1, 9, 4, 8],
      colors: [0xFFDC2626, 0xFF7C3AED],
      careerFocus:
          'Deep research uncovers insights others missed. Work quietly behind the scenes until your strategy is airtight before presenting.',
      healthFocus:
          'Release pent-up tension through brisk exercise or meditation. Prioritize restorative sleep and light evening dinners.',
      financeFocus:
          'Favorable timing for auditing investments, insurance, or joint holdings. Long-term discipline brings strong returns.',
      loveFocus:
          'Vulnerability deepens intimacy. Honest conversation clears unspoken doubts and strengthens loyalty.',
    ),
    'sagittarius': _ZodiacProfile(
      moods: ['Adventurous', 'Upbeat', 'Philosophical', 'Free-spirited', 'Hopeful', 'Expansive'],
      timings: [
        '08:45 AM - 10:00 AM',
        '12:15 PM - 01:30 PM',
        '04:30 PM - 05:45 PM',
        '09:15 AM - 11:00 AM',
        '02:30 PM - 04:15 PM',
        '07:15 AM - 09:00 AM',
      ],
      numbers: [3, 3, 9, 5, 3, 1],
      colors: [0xFFF59E0B, 0xFF9333EA],
      careerFocus:
          'Learning, travel, or mentoring opportunities broaden your career horizon. Say yes to knowledge-sharing that stretches your vision.',
      healthFocus:
          'Fresh air and brisk outdoor movement uplift your mood immediately. Stay mindful of leg and hip flexibility.',
      financeFocus:
          'Plan travel or education expenses in advance so spontaneous enthusiasm stays comfortably within budget.',
      loveFocus:
          'Shared laughter and future dreams bring excitement to your relationship. Keep promises grounded and sincere.',
    ),
    'capricorn': _ZodiacProfile(
      moods: ['Disciplined', 'Steady', 'Ambitious', 'Practical', 'Wise', 'Accomplished'],
      timings: [
        '07:50 AM - 09:05 AM',
        '11:40 AM - 12:55 PM',
        '03:20 PM - 04:35 PM',
        '08:00 AM - 09:45 AM',
        '01:45 PM - 03:30 PM',
        '06:15 AM - 08:00 AM',
      ],
      numbers: [8, 8, 4, 2, 8, 4],
      colors: [0xFF475569, 0xFF3B82F6],
      careerFocus:
          'Structured planning turns complex goals into measurable progress. Elders and superiors respect your reliability and calm execution.',
      healthFocus:
          'Joint care, bone nourishment, and warm oil massage or stretching keep stiffness away after busy days.',
      financeFocus:
          'Conservative, well-researched choices protect capital. Consider setting aside a dedicated milestone fund.',
      loveFocus:
          'Dependability is your love language. Carving out uninterrupted evening time shows your partner how deeply you care.',
    ),
    'aquarius': _ZodiacProfile(
      moods: ['Inventive', 'Independent', 'Visionary', 'Altruistic', 'Curious', 'Progressive'],
      timings: [
        '10:10 AM - 11:25 AM',
        '02:00 PM - 03:15 PM',
        '05:30 PM - 06:45 PM',
        '11:15 AM - 01:00 PM',
        '03:45 PM - 05:30 PM',
        '07:45 AM - 09:30 AM',
      ],
      numbers: [7, 4, 6, 7, 1, 7],
      colors: [0xFF06B6D4, 0xFF6366F1],
      careerFocus:
          'Fresh ideas and technology-driven solutions capture attention. Networking with like-minded innovators sparks a rewarding collaboration.',
      healthFocus:
          'Improve circulation with regular movement breaks and stay hydrated throughout screen-heavy workdays.',
      financeFocus:
          'Evaluate new tech or subscription tools objectively before buying. Original community projects show promising potential.',
      loveFocus:
          'Friendship lies at the heart of your romance. Honest, open-minded dialogue keeps your bond refreshing.',
    ),
    'pisces': _ZodiacProfile(
      moods: ['Dreamy', 'Compassionate', 'Serene', 'Inspired', 'Gentle', 'Spiritual'],
      timings: [
        '09:15 AM - 10:30 AM',
        '01:45 PM - 03:00 PM',
        '06:00 PM - 07:15 PM',
        '07:30 AM - 09:15 AM',
        '04:15 PM - 05:45 PM',
        '05:45 AM - 07:30 AM',
      ],
      numbers: [7, 9, 2, 3, 7, 6],
      colors: [0xFFA855F7, 0xFF2DD4BF],
      careerFocus:
          'Creative intuition guides you toward resonant solutions. Quietly sketching out ideas before sharing helps refine your vision.',
      healthFocus:
          'Foot care, restful sleep, and calming evening meditation restore emotional and physical vitality.',
      financeFocus:
          'Keep receipts organized and double-check payment details to avoid small oversights. Trust measured advice over impulse.',
      loveFocus:
          'Tenderness and empathy flow effortlessly. A heartfelt message or quiet evening together deepens soul connection.',
    ),
  };

  @override
  Future<List<ZodiacSignModel>> getZodiacSigns() async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return _zodiacRaw.map(ZodiacSignModel.fromJson).toList();
  }

  @override
  Future<HoroscopeReadingModel> getHoroscope({
    required String zodiacId,
    required HoroscopeTimeframe timeframe,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 160));
    final normalizedId = zodiacId.trim().toLowerCase();
    final zodiac = _zodiacRaw.firstWhere(
      (item) => item['id'] == normalizedId,
      orElse: () => _zodiacRaw.first,
    );
    final resolvedId = zodiac['id'] as String;
    final profile = _profiles[resolvedId] ?? _profiles['aries']!;
    final tfIndex = timeframe.index;

    final overviewPrediction = _adaptTextForTimeframe(
      profile.financeFocus,
      timeframe,
      resolvedId,
    );

    final raw = <String, dynamic>{
      'zodiac_id': resolvedId,
      'zodiac_name': zodiac['name'],
      'timeframe': timeframe.name,
      'lucky_colors': profile.colors,
      'mood': profile.moods[tfIndex % profile.moods.length],
      'auspicious_timing': profile.timings[tfIndex % profile.timings.length],
      'lucky_number': profile.numbers[tfIndex % profile.numbers.length],
      'overview': _buildSection(
        id: 'overview',
        title: 'Overview',
        prediction: overviewPrediction,
        remedyPrefix: 'Wear a ',
        firstRemedyLabel: 'Pyrite bracelet',
        remedyMiddle: ' or a ',
        secondRemedyLabel: 'Citrine pendant',
        remedySuffix:
            ' to attract steady income and smarter financial decisions.',
        productKeys: const ['pyrite_bracelet', 'citrine_pendant'],
      ),
      'categories': [
        _buildSection(
          id: 'career',
          title: 'Career',
          prediction: _adaptTextForTimeframe(
            profile.careerFocus,
            timeframe,
            resolvedId,
          ),
          remedyPrefix: 'Wear a ',
          firstRemedyLabel: 'Tiger Eye pendant',
          remedyMiddle: ' or ',
          secondRemedyLabel: 'Red Jasper bracelet',
          remedySuffix: ' to boost confidence and workplace determination.',
          productKeys: const ['tiger_eye_pendant', 'red_jasper_bracelet'],
        ),
        _buildSection(
          id: 'health',
          title: 'Health',
          prediction: _adaptTextForTimeframe(
            profile.healthFocus,
            timeframe,
            resolvedId,
          ),
          remedyPrefix: 'Wear a ',
          firstRemedyLabel: '7 Chakra bracelet',
          remedyMiddle: ' or keep an ',
          secondRemedyLabel: 'Amethyst tumble',
          remedySuffix: ' nearby to restore balance and inner calm.',
          productKeys: const ['seven_chakra_bracelet', 'amethyst_tumble'],
        ),
        _buildSection(
          id: 'finance',
          title: 'Finance',
          prediction: _adaptTextForTimeframe(
            profile.financeFocus,
            timeframe,
            resolvedId,
          ),
          remedyPrefix: 'Wear a ',
          firstRemedyLabel: 'Pyrite bracelet',
          remedyMiddle: ' or a ',
          secondRemedyLabel: 'Citrine pendant',
          remedySuffix:
              ' to attract steady income and smarter financial decisions.',
          productKeys: const ['pyrite_bracelet', 'citrine_pendant'],
        ),
        _buildSection(
          id: 'love',
          title: 'Love',
          prediction: _adaptTextForTimeframe(
            profile.loveFocus,
            timeframe,
            resolvedId,
          ),
          remedyPrefix: 'Wear a ',
          firstRemedyLabel: 'Moonstone pendant',
          remedyMiddle: ' or ',
          secondRemedyLabel: 'Rose Quartz bracelet',
          remedySuffix:
              ' to invite emotional balance and deeper romantic understanding.',
          productKeys: const ['moonstone_pendant', 'rose_quartz_bracelet'],
        ),
      ],
    };

    return HoroscopeReadingModel.fromJson(raw);
  }

  @override
  Future<bool> toggleProductFavorite(String productId) async {
    if (_favoriteProductIds.contains(productId)) {
      _favoriteProductIds.remove(productId);
      return false;
    }
    _favoriteProductIds.add(productId);
    return true;
  }

  Map<String, dynamic> _buildSection({
    required String id,
    required String title,
    required String prediction,
    required String remedyPrefix,
    required String firstRemedyLabel,
    required String remedyMiddle,
    required String secondRemedyLabel,
    required String remedySuffix,
    required List<String> productKeys,
  }) {
    final products = productKeys.map((key) {
      final raw = _productsCatalog[key]!;
      return {
        ...raw,
        'is_favorite': _favoriteProductIds.contains(raw['id']),
      };
    }).toList();

    return {
      'id': id,
      'title': title,
      'prediction': prediction,
      'remedy_prefix': remedyPrefix,
      'first_remedy_label': firstRemedyLabel,
      'remedy_middle': remedyMiddle,
      'second_remedy_label': secondRemedyLabel,
      'remedy_suffix': remedySuffix,
      'products': products,
    };
  }

  String _adaptTextForTimeframe(
    String baseText,
    HoroscopeTimeframe timeframe,
    String zodiacId,
  ) {
    if (timeframe == HoroscopeTimeframe.today) {
      return baseText;
    }
    switch (timeframe) {
      case HoroscopeTimeframe.yesterday:
        return baseText
            .replaceAll('Today ', 'Yesterday ')
            .replaceAll('today', 'yesterday');
      case HoroscopeTimeframe.tomorrow:
        return baseText
            .replaceAll('Today ', 'Tomorrow ')
            .replaceAll('today', 'tomorrow');
      case HoroscopeTimeframe.weekly:
        return 'This week for ${_capitalize(zodiacId)}, planetary transits highlight steady growth. $baseText';
      case HoroscopeTimeframe.monthly:
        return 'Throughout this month, ${_capitalize(zodiacId)} natives experience meaningful alignment. $baseText';
      case HoroscopeTimeframe.yearly:
        return 'Over the year ahead, ${_capitalize(zodiacId)} enters a rewarding cycle of clarity and purpose. $baseText';
      case HoroscopeTimeframe.today:
        return baseText;
    }
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}

class _ZodiacProfile {
  final List<String> moods;
  final List<String> timings;
  final List<int> numbers;
  final List<int> colors;
  final String careerFocus;
  final String healthFocus;
  final String financeFocus;
  final String loveFocus;

  const _ZodiacProfile({
    required this.moods,
    required this.timings,
    required this.numbers,
    required this.colors,
    required this.careerFocus,
    required this.healthFocus,
    required this.financeFocus,
    required this.loveFocus,
  });
}
