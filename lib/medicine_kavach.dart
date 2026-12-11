// lib/medicine_kavach.dart
import 'package:flutter/material.dart';
class MedicineKavachScreen extends StatefulWidget {
  const MedicineKavachScreen({super.key});
  @override
  State<MedicineKavachScreen> createState() => _MedicineKavachScreenState();
}
class _MedicineKavachScreenState extends State<MedicineKavachScreen> {
  List<String> medicines = ['BP Tablet - 8 AM - Pending'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medicine Kavach')),
      body: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
            label: const Text('SCAN MEDICINE - CAMERA'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: medicines.length,
              itemBuilder: (c, i) => ListTile(title: Text(medicines[i])),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => medicines.add('New Medicine - + Add')),
        child: const Icon(Icons.add),
      ),
    );
  }
}
