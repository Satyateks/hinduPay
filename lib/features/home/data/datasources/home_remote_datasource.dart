import 'package:hindu_pay/core/widgets/app_img.dart';

import '../../../../core/network/api_client.dart';
import '../models/home_model.dart';

abstract class HomeRemoteDataSource {
  Future<HomeModel> getHome();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  // Retained for future live API integration.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<HomeModel> getHome() async {
    await Future.delayed(const Duration(milliseconds: 600));

    final Map<String, dynamic> response = {
      'quick_actions': [
        {
          'id': 'qa1',
          'title': 'Scan & Pay',
          'icon': 'scan_pay',
          'route': '/upi/scan',
        },
        {
          'id': 'qa2',
          'title': 'Pay to Mobile',
          'icon': 'pay_mobile',
          'route': '/upi/mobile',
        },
        {
          'id': 'qa3',
          'title': 'Bank Transfer',
          'icon': 'bank_transfer',
          'route': '/upi/bank',
        },
        {
          'id': 'qa4',
          'title': 'Recharge',
          'icon': 'recharge',
          'route': '/main/upi',
        },
        {
          'id': 'qa5',//  
          'title': 'Electricity Bill',
          'icon': 'electricity',
          'route': '/main/upi',
        },
        {
          'id': 'qa6',
          'title': 'Book Cylinder',
          'icon': 'cylinder',
          'route': '/main/upi',
        },
        {
          'id': 'qa7',
          'title': 'Wallet',
          'icon': 'wallet',
          'route': '/main/upi',
        },
        {
          'id': 'qa8',
          'title': 'View More',
          'icon': 'view_more',
          'route': 'more',
        },
      ],
      'bank_accounts': [
        {
          'id': 'b1',
          'bank_name': 'Yes Bank',
          'masked_account': 'XX 2097',
          'short_code': 'YB',
          'accent_color': 0xFF1A43BF,
          'balance': 48520.75,
          'show_view_balance_button': true,
        },
        {
          'id': 'b2',
          'bank_name': 'Axis Bank',
          'masked_account': 'XX 4356',
          'short_code': 'AX',
          'accent_color': 0xFF97144D,
          'balance': 19240.00,
          'show_view_balance_button': true,
        },
        {
          'id': 'b3',
          'bank_name': 'HDFC Bank',
          'masked_account': 'XX 8812',
          'short_code': 'HD',
          'accent_color': 0xFF004C8F,
          'balance': 76410.50,
          'show_view_balance_button': true,
        },
      ],
      'daily_horoscope': {
        'title': 'Your Daily Horoscope',
        'lucky_colors': [0xFF8B3DFF, 0xFF3E68FF],
        'mood': 'Nervous',
        'auspicious_time': '01:33 PM - 02:59 PM',
        'lucky_number': '7',
        'route': '/main/horoscope',
      },
      'astrologers': [
        {
          'id': '1',
          'name': 'Sivaguru',
          'image': AppImg.astrologerImg,
          'specialties': ['Astrology', 'Nadi'],
          'languages': 'English Hindi',
          'experience_years': 7,
          'rating': 4.9,
          'review_count_label': '1k+',
          'is_favorite': false,
        },
        {
          'id': '2',
          'name': 'Malishaa',
          'image': AppImg.astrologer1Img,
          'specialties': ['Prashna', 'Tamil'],
          'languages': 'English Hindi',
          'experience_years': 17,
          'rating': 4.8,
          'review_count_label': '2k+',
          'is_favorite': false,
        },
        {
          'id': '3',
          'name': 'Acharya Dev',
          'image': AppImg.astrologer3Img,
          'specialties': ['Vedic', 'Kundli'],
          'languages': 'Hindi Sanskrit',
          'experience_years': 12,
          'rating': 4.9,
          'review_count_label': '3k+',
          'is_favorite': true,
        },
      ],
      'poojas': [
        {
          'id': 'p1',
          'name': 'Rahu Ketu Graha Shanti Pooja',
          'subName': 'Peace & Planetary Balance',
          'image': AppImg.poojaAnushthanImg,
          'price': 2500,
          'original_price': 3500,
          'rating': 4.9,
          'review_count_label': '1k+',
          'is_favorite': false,
        },
        {
          'id': 'p2',
          'name': 'Saraswati Pooja for Career Growth',
          'subName': 'Knowledge, Wisdom & Success',
          'image': AppImg.panditjiImg,
          'price': 2900,
          'original_price': 3799,
          'rating': 4.7,
          'review_count_label': '2k+',
          'is_favorite': false,
        },
        {
          'id': 'p3',
          'name': 'Satyanarayan Katha & Havan',
          'subName': 'Positive Energy for Your Home',
          'image': AppImg.ramMandirImg,
          'price': 1800,
          'original_price': 2400,
          'rating': 4.9,
          'review_count_label': '1k+',
          'is_favorite': false,
        },
      ],
      'temples': [
        {
          'id': 't1',
          'name': 'Shree Ram Mandir',
          'image': AppImg.ramMandirImg,
          'location': 'Ayodhya',
        },
        {
          'id': 't2',
          'name': 'Padmanabhaswamy Temple',
          'image': AppImg.kashiVvishnathImg,
          'location': 'Thiruvananthapuram',
        },
        {
          'id': 't3',
          'name': 'Triveni Sangam Mandir',
          'image': AppImg.triveniMandirImg,
          'location': 'Prayagraj',
        },
      ],
      'promo_banner': {
        'id': 'banner_1',
        'name': 'Support Temples, People & Causes',
        'subtitle':
            'Your contribution helps preserve our heritage and empower communities.',
        'badge_text': '“धर्मो रक्षति रक्षितः”',
        'cta_text': 'Donate Now',
        'image': AppImg.sacredBannerImg,
        'route': '/main/donation',
      },
      'causes': [
        {
          'id': 'c1',
          'category': 'Anna Daan Seva',
          'title': 'Akshaya Patra Maha-Bhandara',
          'image': AppImg.daanSevaImg,
          'collected_amount': 850000,
          'target_amount': 1000000,
        },
        {
          'id': 'c2',
          'category': 'Temple Restoration',
          'title': 'Rebuilding 400-Year-Old Ancient Shiva Temple',
          'image': AppImg.donatTempleImg,
          'collected_amount': 780000,
          'target_amount': 1200000,
        },
      ],
      'shop_categories': [
        {
          'id': 'sc1',
          'title': 'Malas &\nBracelets',
          'image': AppImg.shoppingImg,
          'route': '/main/store',
        },
        {
          'id': 'sc2',
          'title': 'Gemstones &\nCrystals',
          'image': AppImg.diyaImg,
          'route': '/main/store',
        },
        {
          'id': 'sc3',
          'title': 'Pendants &\nJewellery',
          'image': AppImg.ghantiImg,
          'route': '/main/store',
        },
        {
          'id': 'sc4',
          'title': 'Yantras &\nSacred Tools',
          'image': AppImg.damruImg,
          'route': '/main/store',
        },
        {
          'id': 'sc5',
          'title': 'Idols &\nFrames',
          'image': AppImg.pujaThaliImg,
          'route': '/main/store',
        },
        {
          'id': 'sc6',
          'title': 'Pooja\nEssentials',
          'image': AppImg.gangajalImg,
          'route': '/main/store',
        },
      ],
      'bestsellers': [
        {
          'id': 'bs1',
          'title': 'Spiritual Karungali Bracelet',
          'image': AppImg.shoppingImg,
          'price': 2500,
          'original_price': 3500,
          'rating': 4.9,
          'review_count_label': '2k+',
          'is_favorite': false,
        },
        {
          'id': 'bs2',
          'title': 'Natural Citrine Gemstone',
          'image': AppImg.diyaImg,
          'price': 1999,
          'original_price': 2499,
          'rating': 4.8,
          'review_count_label': '2k+',
          'is_favorite': false,
        },
        {
          'id': 'bs3',
          'title': 'Original Rudraksha Mala',
          'image': AppImg.pujaThaliImg,
          'price': 799,
          'original_price': 1299,
          'rating': 4.8,
          'review_count_label': '1k+',
          'is_favorite': false,
        },
      ],
      'astrology': {
        'title': 'Know Your Destiny',
        'subtitle': 'Get personalized astrology guidance',
        'image': AppImg.triveniMandirImg,
      },
      'upcoming_activities': [
        {
          'id': 'a1',
          'title': 'Navratri Puja',
          'date': '2026-10-15',
          'image': AppImg.poojaAnushthanImg,
        },
      ],
      'recommendations': [
        {
          'id': 'r1',
          'title': 'Book a Pandit',
          'image': AppImg.panditjiImg,
          'type': 'pandit',
        },
      ],
    };

    return HomeModel.fromJson(response);
  }
}
