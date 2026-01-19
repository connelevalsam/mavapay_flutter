/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'package:flutter/material.dart';

import '../mavapay_theme.dart';
import 'mavapay_button.dart';

class MavapayPayoutCard extends StatelessWidget {
  final String recipientName;
  final String bankName;
  final String accountNumber;
  final String amount;
  final String currency;
  final bool isProcessing;
  final VoidCallback onConfirm;

  const MavapayPayoutCard({
    super.key,
    required this.recipientName,
    required this.bankName,
    required this.accountNumber,
    required this.amount,
    required this.currency,
    required this.onConfirm,
    this.isProcessing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MavapayTheme.backgroundBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: MavapayTheme.primaryPurple.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Confirm Payout",
            style: TextStyle(
              color: MavapayTheme.primaryGreen,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow("Recipient", recipientName),
          _buildDetailRow("Bank", bankName),
          _buildDetailRow("Account", accountNumber),
          const Divider(color: Colors.white12, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total to Send",
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                "$currency $amount",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          MavapayButton(
            text: "Send Payment",
            isLoading: isProcessing,
            onPressed: onConfirm,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
