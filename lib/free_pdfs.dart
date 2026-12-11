// lib/free_pdfs.dart - Free PDFs + Watermark
import 'package:flutter/material.dart';
class FreePdfsScreen extends StatelessWidget {
  const FreePdfsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Free PDFs - Read Only')),
      body: const Center(child: Text('Free PDFs - Secured Sites Only - Read Only\nWatermark: KavachVerse • Author Name • Developer: Satish Puthran • Logo © Munazza Khan\nCannot Copy - Author Protected')),
    );
  }
}
