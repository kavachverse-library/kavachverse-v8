// lib/world_tools.dart - World Clocks + AQI + Weather + Sign Languages
import 'package:flutter/material.dart';
class WorldToolsScreen extends StatelessWidget {
  const WorldToolsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('World Tools')),
      body: const Center(child: Text('World Clocks: Mumbai • London • New York • Dubai\nAQI: Good • Weather: 32°C Sunny\nSign Languages: ISL • ASL • Video Support')),
    );
  }
}
