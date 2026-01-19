/*
* Created by Connel Asikong on 17/01/2026
*
*/

import 'package:flutter/material.dart';

import '../mavapay_theme.dart';

typedef QRWidgetBuilder = Widget Function(BuildContext context, String invoice);

class LightningQRView extends StatelessWidget {
  final String invoice;
  final String amountSats;
  final QRWidgetBuilder qrView;
  final VoidCallback onCopy;

  const LightningQRView({
    super.key,
    required this.invoice,
    required this.amountSats,
    required this.qrView,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "Pay with Bitcoin Lightning",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "$amountSats SATS",
          style: const TextStyle(color: MavapayTheme.primaryGreen),
        ),
        const SizedBox(height: 20),

        // Placeholder for QR - developer can use any QR lib here
        qrView(context, invoice),

        const SizedBox(height: 16),
        SelectableText(
          invoice,
          maxLines: 1,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: onCopy,
          icon: const Icon(Icons.copy, color: MavapayTheme.primaryGreen),
          label: const Text(
            "Copy Invoice",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
