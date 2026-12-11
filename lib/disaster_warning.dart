// lib/disaster_warning.dart
import 'package:flutter/material.dart';
class DisasterWarningScreen extends StatelessWidget {
  const DisasterWarningScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disaster Early Warning')),
      body: const Center(child: Text('Earthquake: Richter Scale Live\nActive Volcano Alert\nFlood / Stampede Alert\nAI warns 5 mins before danger')),
    );
  }
}
