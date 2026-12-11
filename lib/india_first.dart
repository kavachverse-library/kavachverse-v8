// lib/india_first.dart - KavachVerse V8.0 ULTIMATE
// India First - Preamble + Anthem + Banners + Day/Night

import 'package:flutter/material.dart';

class IndiaFirstScreen extends StatefulWidget {
  const IndiaFirstScreen({super.key});
  @override
  State<IndiaFirstScreen> createState() => _IndiaFirstScreenState();
}

class _IndiaFirstScreenState extends State<IndiaFirstScreen> {
  bool isNight = false;
  String banner = ''; // Admin Control: 'republic' / 'independence' / 'tulu' / 'iaf' / ''

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isNight ? Colors.black : Colors.white,
      appBar: AppBar(
        title: const Text('Preamble - Constitution of India'),
        actions: [
          IconButton(
            icon: Icon(isNight ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: () => setState(() => isNight = !isNight),
            tooltip: 'Day / Night Switch',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (banner.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.amber,
                child: Text('Banner: $banner - Admin Control Hidden',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 16),
            Text('WE, THE PEOPLE OF INDIA...',
              style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold,
                color: isNight ? Colors.white : Colors.black)),
            const SizedBox(height: 12),
            Text('Preamble & Constitution of India - Auto changes country to country.\nFull text loads from secured source.',
              style: TextStyle(color: isNight ? Colors.white70 : Colors.black87)),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Play national_anthem.mp3
                // Auto plays after Splash, country-wise anthem
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('PLAY NATIONAL ANTHEM'),
            ),
            const SizedBox(height: 12),
            const Text('Banners: Jan 26 Republic • Aug 15 Independence • Sept 18 Tulu Day • Oct 8 IAF Day\nAdmin can Hide / Show - Locked',
              textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
