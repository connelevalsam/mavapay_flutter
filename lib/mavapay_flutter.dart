import 'package:flutter/material.dart';
import 'package:mavapay_client/mavapay_client.dart';
import 'package:mavapay_client/src/ui/payout_screen.dart';
import 'package:mavapay_client/src/ui/widgets/mavapay_button.dart';

class Mavapay extends StatelessWidget {
  final String publicKey;
  final int amount;
  final String text;

  const Mavapay({
    Key? key,
    required this.publicKey,
    required this.amount,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final config = MavapayConfig(publicKey: publicKey);
    final client = MavapayClient(config);

    return MavapayButton(
      text: text,
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PayoutScreen(client: client, amount: amount),
          fullscreenDialog: true,
        ),
      ),
    );
  }
}
