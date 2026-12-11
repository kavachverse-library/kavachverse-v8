// lib/feedback_form.dart
import 'package:flutter/material.dart';
class FeedbackFormScreen extends StatelessWidget {
  const FeedbackFormScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            TextField(decoration: InputDecoration(labelText: 'Name')),
            TextField(decoration: InputDecoration(labelText: 'City')),
            TextField(decoration: InputDecoration(labelText: 'How did KavachVerse help you?')),
            SizedBox(height: 20),
            Text('Best feedback shows on Website - Families Say'),
          ],
        ),
      ),
    );
  }
}
