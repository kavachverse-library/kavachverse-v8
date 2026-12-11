// lib/expert_registration.dart
import 'package:flutter/material.dart';
class ExpertRegistrationScreen extends StatelessWidget {
  const ExpertRegistrationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expert Registration')),
      body: const Center(child: Text('Registration Form - Doctor / Lawyer / Teacher / Sign Language / NGO\nWith + Sign')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
