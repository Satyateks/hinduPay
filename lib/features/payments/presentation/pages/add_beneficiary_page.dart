import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/beneficiary.dart';

class AddBeneficiaryPage extends StatefulWidget {
  const AddBeneficiaryPage({super.key});

  @override
  State<AddBeneficiaryPage> createState() => _AddBeneficiaryPageState();
}

class _AddBeneficiaryPageState extends State<AddBeneficiaryPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController(text: 'Rohit Kumar');
  final TextEditingController _ifscController = TextEditingController(text: 'UTIB0000123');
  final TextEditingController _accNumController = TextEditingController(text: '918237464398');
  final TextEditingController _confirmAccNumController = TextEditingController(text: '918237464398');

  String _selectedBank = 'Axis Bank';
  String _selectedAccountType = 'Savings Account';

  final List<String> _bankList = [
    'Axis Bank',
    'State Bank of India',
    'Yes Bank',
    'HDFC Bank',
    'ICICI Bank',
    'Punjab National Bank',
    'Bank of Baroda',
    'Kotak Mahindra Bank',
  ];

  final List<String> _accountTypes = [
    'Savings Account',
    'Current Account',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _ifscController.dispose();
    _accNumController.dispose();
    _confirmAccNumController.dispose();
    super.dispose();
  }

  Beneficiary _buildBeneficiary() {
    final acc = _accNumController.text.trim();
    final masked = acc.length >= 4 ? '**${acc.substring(acc.length - 4)}' : '**0000';
    int color = 0xFF97144D;
    if (_selectedBank.contains('State Bank')) color = 0xFF003366;
    if (_selectedBank.contains('Yes Bank')) color = 0xFF003399;
    if (_selectedBank.contains('HDFC')) color = 0xFF004C8F;

    return Beneficiary(
      id: 'ben_${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      bankName: _selectedBank,
      accountNumberMasked: masked,
      accountNumber: acc,
      ifsc: _ifscController.text.trim(),
      accountType: _selectedAccountType,
      brandColor: color,
    );
  }

  void _onSaveBeneficiaryOnly() {
    if (!_formKey.currentState!.validate()) return;
    final ben = _buildBeneficiary();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Beneficiary ${ben.name} saved successfully!'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
    );
    context.pop(ben);
  }

  void _onSaveAndTransfer() {
    if (!_formKey.currentState!.validate()) return;
    final ben = _buildBeneficiary();

    // Directly navigate to SendMoneyPage (Screen 7) with the beneficiary prefilled
    context.push(
      '/upi/pay',
      extra: {
        'name': ben.name,
        'phone': '${ben.bankName} (${ben.accountNumberMasked})',
        'amount': 14000.0,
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
          'Beneficiary Bank Details',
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
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Account Holder Name
                      _buildFieldLabel('Account Holder Name'),
                      TextFormField(
                        controller: _nameController,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          hintText: 'Enter Account Holder Name',
                          hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.cancel_outlined, size: 18, color: Colors.grey),
                            onPressed: () => _nameController.clear(),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        validator: (v) => (v == null || v.isEmpty) ? 'Please enter name' : null,
                      ),
                      const SizedBox(height: 18),

                      // 2. Bank Selector Dropdown
                      _buildFieldLabel('Bank'),
                      DropdownButtonFormField<String>(
                        value: _selectedBank,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        items: _bankList.map((bank) {
                          return DropdownMenuItem(
                            value: bank,
                            child: Text(bank, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedBank = val);
                        },
                      ),
                      const SizedBox(height: 18),

                      // 3. Account Type Dropdown
                      _buildFieldLabel('Account Type'),
                      DropdownButtonFormField<String>(
                        value: _selectedAccountType,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        items: _accountTypes.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedAccountType = val);
                        },
                      ),
                      const SizedBox(height: 18),

                      // 4. IFSC Code
                      _buildFieldLabel('IFSC Code'),
                      TextFormField(
                        controller: _ifscController,
                        textCapitalization: TextCapitalization.characters,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.5),
                        decoration: InputDecoration(
                          hintText: 'Enter 11-digit IFSC code',
                          hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        validator: (v) => (v == null || v.isEmpty) ? 'Please enter IFSC code' : null,
                      ),
                      const SizedBox(height: 18),

                      // 5. Account Number
                      _buildFieldLabel('Account Number'),
                      TextFormField(
                        controller: _accNumController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          hintText: 'Enter Account Number',
                          hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        validator: (v) => (v == null || v.isEmpty) ? 'Please enter account number' : null,
                      ),
                      const SizedBox(height: 18),

                      // 6. Confirm Account Number
                      _buildFieldLabel('Confirm Account Number'),
                      TextFormField(
                        controller: _confirmAccNumController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          hintText: 'Re-enter Account Number',
                          hintStyle: TextStyle(fontSize: 14, color: Colors.grey[400]),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFFFF5722), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Please confirm account number';
                          if (v != _accNumController.text) return 'Account numbers do not match';
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // ----------------------------------------------------
            // BOTTOM ACTION BUTTONS: Save Beneficiary / Save & Transfer
            // ----------------------------------------------------
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Light / Outlined "Save Beneficiary"
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: _onSaveBeneficiaryOnly,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFFF5722),
                        backgroundColor: const Color(0xFFFFF2EC),
                        side: const BorderSide(color: Color(0xFFFFCCAA)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text(
                        'Save Beneficiary',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Solid Vibrant Orange "Save & Transfer"
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _onSaveAndTransfer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF5722),
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text(
                        'Save & Transfer',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF616161),
        ),
      ),
    );
  }
}
