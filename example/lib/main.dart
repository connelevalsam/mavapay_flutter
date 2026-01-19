import 'package:flutter/material.dart';
import 'package:mavapay_client/mavapay_flutter.dart';

void main() {
  runApp(const MavapayExampleApp());
}

class MavapayExampleApp extends StatelessWidget {
  const MavapayExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mavapay Example')),
      body: Center(
        child: Mavapay(
          publicKey: 'YOUR_API_KEY_HERE', // Replace with your actual API key
          amount: 5000, // 5000 NGN in kobo
          text: 'Initiate Payout',
        ),
      ),
    );
  }
}
