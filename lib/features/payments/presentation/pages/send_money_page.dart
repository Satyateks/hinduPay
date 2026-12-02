import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class PaymentMethodOption {
  final String id;
  final String bankName;
  final String maskedAccount;
  final String code;
  final Color brandColor;

  const PaymentMethodOption({
    required this.id,
    required this.bankName,
    required this.maskedAccount,
    required this.code,
    required this.brandColor,
  });
}

class SendMoneyPage extends StatefulWidget {
  final String? recipientName;
  final String? recipientPhone;
  final double? initialAmount;
  final String? initialNote;

  const SendMoneyPage({
    super.key,
    this.recipientName,
    this.recipientPhone,
    this.initialAmount,
    this.initialNote,
  });

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  late String _recipientName;
  late String _recipientPhone;
  String _amountStr = '14,000';
  String _note = 'Add Note';

  final List<PaymentMethodOption> _accounts = const [
    PaymentMethodOption(
      id: 'acc_axis',
      bankName: 'Axis Bank',
      maskedAccount: '**4398',
      code: 'A',
      brandColor: Color(0xFF97144D),
    ),
    PaymentMethodOption(
      id: 'acc_sbi',
      bankName: 'State Bank of India',
      maskedAccount: '**0215',
      code: 'SBI',
      brandColor: Color(0xFF003366),
    ),
    PaymentMethodOption(
      id: 'acc_yes',
      bankName: 'Yes Bank',
      maskedAccount: '**3297',
      code: 'YES',
      brandColor: Color(0xFF003399),
    ),
  ];

  late PaymentMethodOption _selectedAccount;

  @override
  void initState() {
    super.initState();
    _recipientName = widget.recipientName ?? 'Rohan Kumar';
    _recipientPhone = widget.recipientPhone ?? '+91 70826 60755';
    if (widget.initialAmount != null && widget.initialAmount! > 0) {
      _amountStr = widget.initialAmount!.toStringAsFixed(0);
    }
    if (widget.initialNote != null && widget.initialNote!.isNotEmpty) {
      _note = widget.initialNote!;
    }
    _selectedAccount = _accounts[2]; // Default to Yes Bank **3297 matching mockup
  }

  double get _numericAmount {
    final clean = _amountStr.replaceAll(',', '').trim();
    return double.tryParse(clean) ?? 0;
  }

  void _onKeyPress(String key) {
    HapticFeedback.lightImpact();
    setState(() {
      String current = _amountStr.replaceAll(',', '');
      if (current == '0' || current == '14000') {
        current = '';
      }

      if (key == '.') {
        if (!current.contains('.')) {
          current = current.isEmpty ? '0.' : '$current.';
        }
      } else {
        if (current.length < 7) {
          current = '$current$key';
        }
      }

      if (current.isEmpty) {
        _amountStr = '0';
      } else {
        _amountStr = current;
      }
    });
  }

  void _onBackspace() {
    HapticFeedback.lightImpact();
    setState(() {
      String current = _amountStr.replaceAll(',', '');
      if (current.isNotEmpty) {
        current = current.substring(0, current.length - 1);
      }
      _amountStr = current.isEmpty ? '0' : current;
    });
  }

  void _showAddNoteDialog() {
    final controller = TextEditingController(text: _note == 'Add Note' ? '' : _note);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Add Payment Note', style: TextStyle(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'e.g. Temple Seva, Rent, Groceries',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _note = controller.text.trim().isEmpty ? 'Add Note' : controller.text.trim();
              });
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5722),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Save Note'),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SCREEN 8: SELECT PAYMENT METHOD MODAL BOTTOM SHEET
  // ---------------------------------------------------------------------------
  void _showSelectPaymentMethodSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Handle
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
                  const SizedBox(height: 14),

                  // Header with Close X
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Payment Method',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, color: Colors.grey, size: 22),
                        onPressed: () => Navigator.pop(sheetContext),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Bank Accounts List
                  ..._accounts.map((acc) {
                    final isSelected = _selectedAccount.id == acc.id;
                    return InkWell(
                      onTap: () {
                        setState(() => _selectedAccount = acc);
                        Navigator.pop(sheetContext);
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                        child: Row(
                          children: [
                            // Bank Logo
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: acc.brandColor,
                              ),
                              child: Center(
                                child: Text(
                                  acc.code,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Bank Name & Masked Acc
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    acc.bankName,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF212121),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    acc.maskedAccount,
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),

                            // Radio selection icon
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              color: isSelected ? const Color(0xFFFF5722) : Colors.grey[400],
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 14),
                  Divider(height: 1, thickness: 1, color: Colors.grey[200]),
                  const SizedBox(height: 14),

                  const Text(
                    'Add Payment Methods',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF757575),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Add Bank Account
                  _addMethodTile(
                    icon: Icons.account_balance_outlined,
                    label: '+ ADD BANK ACCOUNT',
                    onTap: () {
                      Navigator.pop(sheetContext);
                      context.push('/upi/settings');
                    },
                  ),

                  // RuPay Credit Card on UPI
                  _addMethodTile(
                    icon: Icons.credit_card_rounded,
                    label: 'RUPAY CREDIT CARD ON UPI',
                    onTap: () {
                      Navigator.pop(sheetContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('RuPay Credit Card linking initiated')),
                      );
                    },
                  ),

                  // Add Wallet / PPI
                  _addMethodTile(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'ADD WALLET / PPI INTEROPERABLE',
                    onTap: () {
                      Navigator.pop(sheetContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('PPI Wallet linking initiated')),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _addMethodTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF616161), size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 13, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _onProceedToPin() {
    final amount = _numericAmount;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    // Navigate to Screen 9: UpiPinPage
    context.push(
      '/upi/pin',
      extra: {
        'name': _recipientName,
        'phone': _recipientPhone,
        'amount': amount,
        'note': _note == 'Add Note' ? 'Payment' : _note,
        'bankName': _selectedAccount.bankName,
        'maskedAccount': _selectedAccount.maskedAccount,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF212121), size: 19),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Sent to',
          style: TextStyle(
            color: Color(0xFF1E1E1E),
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ----------------------------------------------------
            // RECIPIENT PROFILE HEADER
            // ----------------------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFFD9C2),
                    ),
                    child: Center(
                      child: Text(
                        _recipientName.isNotEmpty ? _recipientName[0] : 'U',
                        style: const TextStyle(
                          color: Color(0xFFE65100),
                          fontWeight: FontWeight.w800,
                          fontSize: 24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _recipientName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _recipientPhone,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ----------------------------------------------------
            // ENTER AMOUNT DISPLAY & ADD NOTE
            // ----------------------------------------------------
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Enter Amount',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Giant bold currency display
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Text(
                        '₹ ',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF212121),
                        ),
                      ),
                      Text(
                        _amountStr,
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1E1E1E),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Add Note Capsule Button
                  InkWell(
                    onTap: _showAddNoteDialog,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Text(
                        _note,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF616161),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ----------------------------------------------------
            // DEBIT BANK SELECTOR BAR WITH CHECK BALANCE
            // ----------------------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F9FB),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    // Tappable Bank Selector (opens Screen 8)
                    Expanded(
                      child: InkWell(
                        onTap: _showSelectPaymentMethodSheet,
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _selectedAccount.brandColor,
                              ),
                              child: Center(
                                child: Text(
                                  _selectedAccount.code,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${_selectedAccount.bankName.toUpperCase()} ${_selectedAccount.maskedAccount}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF212121),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: Color(0xFF616161)),
                          ],
                        ),
                      ),
                    ),

                    // Check Balance button
                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Available Balance: ₹42,850.00 in ${_selectedAccount.bankName}'),
                            backgroundColor: const Color(0xFF003366),
                          ),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        child: Text(
                          'Check Balance',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E88E5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ----------------------------------------------------
            // SOLID VIBRANT ORANGE "PROCEED" BUTTON
            // ----------------------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onProceedToPin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5722), // Vibrant orange
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text(
                    'Proceed',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ----------------------------------------------------
            // CUSTOM 12-KEY NUMERIC KEYPAD
            // ----------------------------------------------------
            Container(
              color: const Color(0xFFFAFAFA),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _keypadRow(['1', '2', '3'], ['', 'ABC', 'DEF']),
                  _keypadRow(['4', '5', '6'], ['GHI', 'JKL', 'MNO']),
                  _keypadRow(['7', '8', '9'], ['PQRS', 'TUV', 'WXYZ']),
                  _keypadBottomRow(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _keypadRow(List<String> digits, List<String> subs) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(3, (idx) {
          return _keypadButton(digits[idx], subs[idx]);
        }),
      ),
    );
  }

  Widget _keypadBottomRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Period (.)
          InkWell(
            onTap: () => _onKeyPress('.'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 100,
              height: 52,
              alignment: Alignment.center,
              child: const Text(
                '.',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF212121)),
              ),
            ),
          ),

          // Zero (0)
          _keypadButton('0', ''),

          // Backspace (⌫)
          InkWell(
            onTap: _onBackspace,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 100,
              height: 52,
              alignment: Alignment.center,
              child: const Icon(Icons.backspace_outlined, size: 22, color: Color(0xFF212121)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _keypadButton(String digit, String sub) {
    return InkWell(
      onTap: () => _onKeyPress(digit),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        height: 52,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              digit,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF212121),
              ),
            ),
            if (sub.isNotEmpty)
              Text(
                sub,
                style: const TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9E9E9E),
                  letterSpacing: 0.5,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
