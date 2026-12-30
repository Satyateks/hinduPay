import '../../../../core/widgets/app_img.dart';
import '../models/product_detail_model.dart';

abstract class ProductRemoteDataSource {
  Future<ProductDetailModel> getProductDetails(String productId);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl();

  static final List<Map<String, dynamic>> _recommendedPool = [
    {
      'id': 'rec_1',
      'name': 'Brass Ganesha Murti',
      'image': AppImg.mandirImg,
      'price': 2999,
      'original_price': 3499,
      'discount_percentage': 14,
      'rating': 4.9,
      'review_count': 16000,
    },
    {
      'id': 'rec_2',
      'name': 'Brass Pooja Thali Set',
      'image': AppImg.pujaThaliImg,
      'price': 1999,
      'original_price': 2299,
      'discount_percentage': 13,
      'rating': 4.9,
      'review_count': 16000,
    },
    {
      'id': 'rec_3',
      'name': 'Spiritual Rudraksha Mala',
      'image': AppImg.ghantiImg,
      'price': 2500,
      'original_price': 3100,
      'discount_percentage': 19,
      'rating': 4.9,
      'review_count': 16000,
    },
    {
      'id': 'rec_4',
      'name': 'Brass Diya Set',
      'image': AppImg.diyaImg,
      'price': 499,
      'original_price': 699,
      'discount_percentage': 29,
      'rating': 4.7,
      'review_count': 1240,
    },
  ];

  static final Map<String, Map<String, dynamic>> _catalog = {
    'p_1': {
      'id': 'p_1',
      'name': 'Brass Daily Pooja Thali Set',
      'category_title': 'Daily Pooja Essentials',
      'description':
          'Handcrafted pure brass daily pooja thali set complete with diya, incense holder, kumkum-haldi katori, and bell. Ideal for daily worship, aarti, and auspicious gifting.',
      'images': [
        AppImg.pujaThaliImg,
        AppImg.diyaImg,
        AppImg.ghantiImg,
        AppImg.gangajalImg,
      ],
      'price': 1999,
      'original_price': 2299,
      'discount_percentage': 13,
      'rating': 4.9,
      'review_count': 16000,
      'sizes': [
        {'label': 'Small', 'price': 1499, 'original_price': 1799, 'sku': '531051-10'},
        {'label': 'Medium', 'price': 1999, 'original_price': 2299, 'sku': '531051-12'},
        {'label': 'Regular', 'price': 2499, 'original_price': 2899, 'sku': '531051-14'},
      ],
      'sku': '531051-12',
      'categories': ['Pooja Essentials', 'Brassware'],
      'tags': ['bestsellers', 'daily-pooja'],
      'estimated_delivery': '14 January - 19 January',
      'viewing_count': 58,
      'about_points': [
        'Crafted from 100% heavy-gauge pure brass with a radiant golden polish.',
        'Includes thali plate, Pancharti diya, agarbatti stand, chandan & roli bowls.',
        'Corrosion-resistant finish designed for effortless everyday cleaning.',
        'Suitable for home mandir, Griha Pravesh, Diwali, and festive gifting.',
        'Packed securely in eco-friendly cushioned gift-ready packaging.',
      ],
      'product_information': {
        'material': 'Pure Heavy-Gauge Brass',
        'finish': 'Mirror Golden Polish',
        'diameter': '10 Inches (Medium)',
        'usage': 'Daily Puja, Aarti, Festivals, Gifting',
        'weight': 'Approx. 850 g',
        'packaging': 'Gift-Ready Protective Box',
      },
    },
    'p_2': {
      'id': 'p_2',
      'name': 'Brass Temple Ghanti',
      'category_title': 'Temple & Mandir Bells',
      'description':
          'Resonant handcrafted brass pooja bell (Ghanti) with sacred Garuda/Nandi motif for pure, long-lasting vibrations during aarti.',
      'images': [
        AppImg.ghantiImg,
        AppImg.pujaThaliImg,
        AppImg.damruImg,
        AppImg.diyaImg,
      ],
      'price': 499,
      'original_price': 699,
      'discount_percentage': 29,
      'rating': 4.8,
      'review_count': 3200,
      'sizes': [
        {'label': 'Small', 'price': 399, 'original_price': 549, 'sku': '412010-08'},
        {'label': 'Medium', 'price': 499, 'original_price': 699, 'sku': '412010-10'},
        {'label': 'Regular', 'price': 699, 'original_price': 949, 'sku': '412010-12'},
      ],
      'sku': '412010-10',
      'categories': ['Pooja Essentials', 'Bells'],
      'tags': ['bestsellers', 'temple'],
      'estimated_delivery': '15 January - 20 January',
      'viewing_count': 34,
      'about_points': [
        'Produces clear, auspicious Om resonance during daily aarti.',
        'Ergonomic carved handle for comfortable grip.',
        'Solid brass casting built to last generations.',
      ],
      'product_information': {
        'material': 'Solid Brass',
        'finish': 'Antique Golden Polish',
        'diameter': '3.5 Inches',
        'usage': 'Aarti, Home Mandir, Temple Worship',
        'weight': 'Approx. 320 g',
        'packaging': 'Protective Box',
      },
    },
    'rec_1': {
      'id': 'rec_1',
      'name': 'Brass Ganesha Murti',
      'category_title': 'Sacred Idols & Murtis',
      'description':
          'Intricately sculpted brass Lord Ganesha idol seated on a lotus pedestal, bringing wisdom, prosperity, and auspicious beginnings to your home.',
      'images': [
        AppImg.mandirImg,
        AppImg.pujaThaliImg,
        AppImg.diyaImg,
        AppImg.ghantiImg,
      ],
      'price': 2999,
      'original_price': 3499,
      'discount_percentage': 14,
      'rating': 4.9,
      'review_count': 16000,
      'sizes': [
        {'label': 'Small', 'price': 1999, 'original_price': 2499, 'sku': '781020-06'},
        {'label': 'Medium', 'price': 2999, 'original_price': 3499, 'sku': '781020-09'},
        {'label': 'Regular', 'price': 3999, 'original_price': 4699, 'sku': '781020-12'},
      ],
      'sku': '781020-09',
      'categories': ['Idols & Murtis', 'Brassware'],
      'tags': ['bestsellers', 'ganesha'],
      'estimated_delivery': '14 January - 18 January',
      'viewing_count': 72,
      'about_points': [
        'Fine artisan carving using traditional lost-wax brass casting.',
        'Ideal for home altar, office desk, and housewarming gifts.',
        'Tarnish-resistant antique polish.',
      ],
      'product_information': {
        'material': 'Pure Brass',
        'finish': 'Antique Matte Gold',
        'diameter': '6 Inches Height',
        'usage': 'Home Altar, Gifting, Vastu',
        'weight': 'Approx. 1.2 kg',
        'packaging': 'Velvet-Lined Gift Box',
      },
    },
  };

  @override
  Future<ProductDetailModel> getProductDetails(String productId) async {
    await Future.delayed(const Duration(milliseconds: 450));

    final template = _catalog[productId] ?? _catalog['p_1']!;
    final Map<String, dynamic> response = {
      ...template,
      'id': productId,
      'included_items': const [
        {
          'id': 'item_1',
          'name': 'Brass Puja Thali',
          'image': AppImg.pujaThaliImg,
          'quantity': '1 Pc',
        },
        {
          'id': 'item_2',
          'name': 'Brass Kalash',
          'image': AppImg.damruImg,
          'quantity': '1 Pc',
        },
        {
          'id': 'item_3',
          'name': 'Brass Diya',
          'image': AppImg.diyaImg,
          'quantity': '2 Pcs',
        },
        {
          'id': 'item_4',
          'name': 'Agarbatti Stand',
          'image': AppImg.ghantiImg,
          'quantity': '1 Pc',
        },
      ],
      'delivery_information': const {
        'delivery_text': 'Free shipping on orders over ₹499.',
        'return_text': 'Support from 8:30 AM to 10:00 PM everyday.',
        'trusted_text':
            'Not impressed? Get a refund. You have 180 days to break our hearts.',
      },
      'recommended_products': _recommendedPool
          .where((item) => item['id'] != productId)
          .toList(),
    };

    return ProductDetailModel.fromJson(response);
  }
}
