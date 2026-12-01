import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TransactionItem {
  final String title;
  final String time;
  final double amount;
  final bool isCredit;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String? upiId;
  final String? refId;

  const TransactionItem({
    required this.title,
    required this.time,
    required this.amount,
    required this.isCredit,
    required this.icon,
    this.iconBg = const Color(0xFFFFF2E8),
    this.iconColor = const Color(0xFFE65100),
    this.upiId,
    this.refId,
  });
}

class TransactionGroup {
  final String date;
  final List<TransactionItem> items;

  const TransactionGroup({
    required this.date,
    required this.items,
  });
}

class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  final List<TransactionGroup> _historyGroups = const [
    TransactionGroup(
      date: '15 Nov 2024',
      items: [
        TransactionItem(
          title: 'Sumit',
          time: '2:56 PM',
          amount: 400,
          isCredit: false,
          icon: Icons.person_rounded,
          iconBg: Color(0xFFFFECE5),
          iconColor: Color(0xFFE65100),
          upiId: 'sumit.kumar@okaxis',
          refId: 'UPI/432098112344',
        ),
        TransactionItem(
          title: 'Ram Mandir',
          time: '2:00 PM',
          amount: 501,
          isCredit: false,
          icon: Icons.temple_hindu_rounded,
          iconBg: Color(0xFFFFF3E0),
          iconColor: Color(0xFFF57C00),
          upiId: 'shriram.mandir@yesbank',
          refId: 'UPI/432097654129',
        ),
      ],
    ),
    TransactionGroup(
      date: '13 Nov 2024',
      items: [
        TransactionItem(
          title: 'Ram Mandir',
          time: '3:30 PM',
          amount: 251,
          isCredit: false,
          icon: Icons.temple_hindu_rounded,
          iconBg: Color(0xFFFFF3E0),
          iconColor: Color(0xFFF57C00),
          upiId: 'shriram.mandir@yesbank',
          refId: 'UPI/431876543210',
        ),
        TransactionItem(
          title: 'Smrita Bharti',
          time: '2:00 PM',
          amount: 1400,
          isCredit: true,
          icon: Icons.person_rounded,
          iconBg: Color(0xFFE8F5E9),
          iconColor: Color(0xFF2E7D32),
          upiId: 'smrita.bharti@okhdfcbank',
          refId: 'UPI/431871234987',
        ),
      ],
    ),
    TransactionGroup(
      date: '12 Nov 2024',
      items: [
        TransactionItem(
          title: 'Shopping',
          time: '8:27 PM',
          amount: 705,
          isCredit: false,
          icon: Icons.shopping_bag_outlined,
          iconBg: Color(0xFFEDE7F6),
          iconColor: Color(0xFF673AB7),
          upiId: 'merchant.pay@icici',
          refId: 'UPI/431765432109',
        ),
        TransactionItem(
          title: 'Astrology Reading',
          time: '2:17 PM',
          amount: 99,
          isCredit: false,
          icon: Icons.auto_awesome_rounded,
          iconBg: Color(0xFFFFF8E1),
          iconColor: Color(0xFFFFA000),
          upiId: 'astrology.seva@upi',
          refId: 'UPI/431754321876',
        ),
        TransactionItem(
          title: 'Harshit',
          time: '1:45 PM',
          amount: 2900,
          isCredit: true,
          icon: Icons.person_rounded,
          iconBg: Color(0xFFE8F5E9),
          iconColor: Color(0xFF2E7D32),
          upiId: 'harshit.singh@okaxis',
          refId: 'UPI/431743219876',
        ),
        TransactionItem(
          title: 'ICICI Bank',
          time: '1:12 PM',
          amount: 30000,
          isCredit: true,
          icon: Icons.account_balance_rounded,
          iconBg: Color(0xFFE0F2F1),
          iconColor: Color(0xFF00796B),
          upiId: 'salary.credit@icici',
          refId: 'UPI/431732109876',
        ),
        TransactionItem(
          title: 'Shopping',
          time: '11:23 AM',
          amount: 705,
          isCredit: false,
          icon: Icons.shopping_bag_outlined,
          iconBg: Color(0xFFEDE7F6),
          iconColor: Color(0xFF673AB7),
          upiId: 'retail.store@paytm',
          refId: 'UPI/431721098765',
        ),
      ],
    ),
    TransactionGroup(
      date: '10 Nov 2024',
      items: [
        TransactionItem(
          title: 'Shopping',
          time: '10:11 PM',
          amount: 110,
          isCredit: false,
          icon: Icons.shopping_bag_outlined,
          iconBg: Color(0xFFEDE7F6),
          iconColor: Color(0xFF673AB7),
          upiId: 'grocery.hub@ybl',
          refId: 'UPI/431521098765',
        ),
      ],
    ),
  ];

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.help_outline_rounded, color: Color(0xFFE65100)),
            SizedBox(width: 10),
            Text('Need Help?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        content: const Text(
          'Transactions usually take 1-3 seconds. If your money was debited but not received by beneficiary, NPCI rules state it will be auto-refunded to your bank within 24 to 48 hours.',
          style: TextStyle(fontSize: 14, height: 1.5, color: Color(0xFF424242)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Contact Support', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE65100),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Got It'),
          ),
        ],
      ),
    );
  }

  void _showTransactionDetails(TransactionItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: item.iconBg,
              ),
              child: Icon(item.icon, color: item.iconColor, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
            ),
            const SizedBox(height: 4),
            Text(
              item.isCredit ? 'Received into HinduPay UPI' : 'Paid from HinduPay UPI',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 14),
            Text(
              '${item.isCredit ? '+' : '-'} ₹${item.amount.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: item.isCredit ? const Color(0xFF2E7D32) : const Color(0xFFD32F2F),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF9F9FB),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  _detailRow('Status', 'Completed Successfully', isStatus: true),
                  const Divider(height: 20),
                  _detailRow('Time', item.time),
                  const Divider(height: 20),
                  _detailRow('UPI ID', item.upiId ?? 'upi.merchant@okaxis'),
                  const Divider(height: 20),
                  _detailRow('UPI Ref No.', item.refId ?? 'UPI/432098112344'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Receipt downloaded')),
                      );
                    },
                    icon: const Icon(Icons.share_outlined, size: 18),
                    label: const Text('Share Receipt'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF424242),
                      side: BorderSide(color: Colors.grey[300]!),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                if (!item.isCredit) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        context.push(
                          '/upi/pay',
                          extra: {
                            'name': item.title,
                            'phone': item.upiId ?? '+91 70826 60755',
                            'amount': item.amount,
                          },
                        );
                      },
                      icon: const Icon(Icons.repeat_rounded, size: 18),
                      label: const Text('Pay Again'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE65100),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        if (isStatus)
          Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Color(0xFF2E7D32), size: 16),
              const SizedBox(width: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
              ),
            ],
          )
        else
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF212121)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFDF9),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF212121), size: 19),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Transaction History',
          style: TextStyle(
            color: Color(0xFF1E1E1E),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF757575), width: 1.5),
              ),
              child: const Center(
                child: Text(
                  '?',
                  style: TextStyle(
                    color: Color(0xFF424242),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            onPressed: _showHelpDialog,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _historyGroups.length,
        itemBuilder: (context, groupIndex) {
          final group = _historyGroups[groupIndex];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 14, bottom: 8, left: 4),
                child: Text(
                  group.date,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: List.generate(group.items.length, (itemIndex) {
                    final item = group.items[itemIndex];
                    final isLast = itemIndex == group.items.length - 1;

                    return InkWell(
                      onTap: () => _showTransactionDetails(item),
                      borderRadius: BorderRadius.circular(16),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            child: Row(
                              children: [
                                // Icon Circle
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: item.iconBg,
                                  ),
                                  child: Icon(item.icon, color: item.iconColor, size: 22),
                                ),
                                const SizedBox(width: 14),

                                // Title and Time
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF212121),
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        item.time,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF9E9E9E),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Amount
                                Text(
                                  '${item.isCredit ? '+' : '-'} ₹${item.amount.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: item.isCredit
                                        ? const Color(0xFF2E7D32)
                                        : const Color(0xFFD32F2F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!isLast)
                            Divider(
                              height: 1,
                              thickness: 1,
                              indent: 72,
                              endIndent: 14,
                              color: Colors.grey[100],
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
