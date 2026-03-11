import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Last Updated: March 10, 2024",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 24),
            Text(
              "1. Information Collection",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "We collect information from you when you register on our site, place an order, subscribe to our newsletter or fill out a form. When ordering or registering on our site, as appropriate, you may be asked to enter your: name, e-mail address, mailing address, phone number or credit card information.",
              style: TextStyle(color: Color(0xFF424242), height: 1.5),
            ),
            SizedBox(height: 24),
            Text(
              "2. Use of Information",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Any of the information we collect from you may be used in one of the following ways: To personalize your experience, to improve our website, to improve customer service, and to process transactions.",
              style: TextStyle(color: Color(0xFF424242), height: 1.5),
            ),
            SizedBox(height: 24),
            Text(
              "3. Information Protection",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "We implement a variety of security measures to maintain the safety of your personal information when you place an order or enter, submit, or access your personal information.",
              style: TextStyle(color: Color(0xFF424242), height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
