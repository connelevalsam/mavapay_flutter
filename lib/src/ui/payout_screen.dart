/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mavapay_client/mavapay_client.dart';
import 'package:mavapay_client/src/ui/mavapay_theme.dart';
import 'package:mavapay_client/src/ui/widgets/mavapay_button.dart';

class PayoutScreen extends StatefulWidget {
  final MavapayClient client;
  final int amount;

  const PayoutScreen({Key? key, required this.client, required this.amount})
    : super(key: key);

  @override
  State<PayoutScreen> createState() => _PayoutScreenState();
}

class _PayoutScreenState extends State<PayoutScreen> {
  final _pageController = PageController();

  // State
  List<Bank> _banks = [];
  Bank? _selectedBank;
  final _accountNumberController = TextEditingController();
  late final TextEditingController _amountController;
  String? _accountName;
  QuoteData? _quoteData;

  // Status
  bool _isLoading = false;
  String? _verificationMessage;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.amount.toStringAsFixed(2),
    );
    _fetchBanks();
  }

  Future<void> _fetchBanks() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final banks = await widget.client.verification.getBanks();
      if (mounted) {
        setState(() {
          _banks = banks;
        });
      }
    } catch (e) {
      _showErrorSnackBar('Failed to fetch banks: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _verifyAccount() async {
    if (_selectedBank == null || _accountNumberController.text.isEmpty) {
      _showErrorSnackBar('Please select a bank and enter an account number.');
      return;
    }
    setState(() {
      _isLoading = true;
    });
    try {
      final response = await widget.client.verification.verifyAccount(
        _accountNumberController.text,
        _selectedBank!.code,
      );
      if (response.status == 'ok' && response.data != null) {
        setState(() {
          _accountName = response.data!.accountName;
        });
        _pageController.animateToPage(
          1,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        _showErrorSnackBar(
          'Verification failed: ${response.message ?? 'Unknown error'}',
        );
        setState(() {
          _accountName = null;
        });
      }
    } catch (e) {
      _showErrorSnackBar('An error occurred: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _createQuote() async {
    setState(() {
      _isLoading = true;
    });
    int amount = widget.amount * 100;
    final request = QuoteRequest(
      amount: amount,
      sourceCurrency: 'BTCSAT',
      targetCurrency: 'NGNKOBO',
      paymentMethod: 'LIGHTNING',
      paymentCurrency: 'NGNKOBO',
      autopayout: true,
      beneficiary: Beneficiary(
        bankAccountNumber: _accountNumberController.text,
        bankAccountName: _accountName!,
        bankCode: _selectedBank!.code,
        bankName: _selectedBank!.name,
      ),
    );

    try {
      final response = await widget.client.quote.createQuote(request);
      if (response.status == 'ok' && response.data != null) {
        setState(() {
          _quoteData = response.data;
        });
        _pageController.animateToPage(
          2,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        log("This is the error - ${response.message}");
        _showErrorSnackBar(
          'Failed to create quote. Status: ${response.message}',
        );
      }
    } catch (e) {
      _showErrorSnackBar('An error occurred: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: MavapayTheme.errorRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: MavapayTheme.theme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MavaPay Checkout'),
          elevation: 0,
          backgroundColor: MavapayTheme.backgroundBlack,
        ),
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildBankAndAccountPage(),
            _buildConfirmationPage(),
            _buildSuccessPage(),
          ],
        ),
      ),
    );
  }

  Widget _buildBankAndAccountPage() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<Bank>(
            isExpanded: true,
            value: _selectedBank,
            hint: const Text('Select a bank'),
            onChanged: (bank) {
              setState(() {
                _selectedBank = bank;
              });
            },
            items: _banks.map((bank) {
              return DropdownMenuItem(
                value: bank,
                child: Text(bank.name, overflow: TextOverflow.ellipsis),
              );
            }).toList(),
            decoration: const InputDecoration(
              labelText: 'Bank',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _accountNumberController,
            decoration: const InputDecoration(
              labelText: 'Account Number',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _amountController,
            readOnly: true,
            decoration: const InputDecoration(
              labelText: 'Amount (NGN)',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const Spacer(),
          MavapayButton(
            onPressed: _verifyAccount,
            text: 'Verify Account',
            isLoading: _isLoading,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildConfirmationPage() {
    if (_accountName == null || _selectedBank == null) {
      // Should not happen, but as a fallback
      return const Center(child: Text('Something went wrong.'));
    }
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            title: const Text('Account Name'),
            subtitle: Text(
              _accountName!,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Account Number'),
            subtitle: Text(
              _accountNumberController.text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Bank'),
            subtitle: Text(
              _selectedBank!.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Amount'),
            subtitle: Text(
              "NGN ${_amountController.text}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: MavapayTheme.primaryGreen,
              ),
            ),
          ),
          const Spacer(),
          MavapayButton(
            onPressed: _createQuote,
            text: 'Create Quote',
            isLoading: _isLoading,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSuccessPage() {
    if (_quoteData == null) {
      return const Center(child: Text('Quote creation in progress...'));
    }
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Quote created successfully!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: MavapayTheme.primaryGreen,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SelectableText(_quoteData!.invoice, textAlign: TextAlign.center),
          const Spacer(),
          MavapayButton(
            onPressed: () => Navigator.of(context).pop(),
            text: 'Done',
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
