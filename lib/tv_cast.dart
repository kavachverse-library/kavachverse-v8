// lib/tv_cast.dart - KavachVerse V8.0 ULTIMATE
// TV Cast + Web Browser - One Tap Cast

import 'package:flutter/material.dart';

class TvCastScreen extends StatelessWidget {
  const TvCastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('KavachVerse - TV Cast'),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cast, size: 100, color: Colors.amber),
            const SizedBox(height: 20),
            const Text('Har Yatra Surakshit, Har Kitab Saath.',
              style: TextStyle(color: Colors.white, fontSize: 22),
              textAlign: TextAlign.center),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Connect Cast API - Chromecast / AirPlay / Miracast
                // Shows Library + Family Map + SOS on TV
              },
              icon: const Icon(Icons.tv),
              label: const Text('CAST TO TV - 1 TAP'),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Open Web Browser Link - Zero App
                // Family opens via WhatsApp / SMS link
              },
              icon: const Icon(Icons.language),
              label: const Text('OPEN IN WEB BROWSER'),
            ),
            const SizedBox(height: 16),
            const Text('Senior Mode: Big Text ON',
              style: TextStyle(color: Colors.amber)),
            const Text('Family Map • Library • SOS Alert on TV',
              style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
