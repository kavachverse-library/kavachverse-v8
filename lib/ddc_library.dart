// lib/ddc_library.dart
import 'package:flutter/material.dart';
class DdcLibraryScreen extends StatelessWidget {
  const DdcLibraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DDC Library')),
      body: const Center(child: Text('DDC / Call No. / Categories / Genres\nAll with + Sign')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
