// lib/medicine_kavach.dart - KavachVerse V8.0 ULTIMATE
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
            onPressed: () {
              // TODO: Open Camera - AI Scan Strip
              // AI: Name, Dose, Left, Expiry, Fake or Real
            },
            icon: const Icon(Icons.camera_alt),
            label: const Text('SCAN MEDICINE - CAMERA'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: medicines.length,
              itemBuilder: (c, i) => ListTile(
                title: Text(medicines[i]),
                trailing: const Icon(Icons.notifications_active),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => medicines.add('New Medicine - + Add Name / Dose / Time')),
        child: const Icon(Icons.add), // + Sign - Add for Everyone
        tooltip: 'Add Medicine +',
      ),
    );
  }
}

// lib/ddc_library.dart - DDC + Call No. + Categories + Genres with +
class DdcLibraryScreen extends StatelessWidget {
  const DdcLibraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DDC Library')),
      body: const Center(child: Text('DDC / Call No. / Categories / Genres\nAll with + Sign - Admin / Expert can Add')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, // TODO: Add DDC Entry +
        child: const Icon(Icons.add),
      ),
    );
  }
}

// lib/expert_registration.dart - Registration Forms with +
class ExpertRegistrationScreen extends StatelessWidget {
  const ExpertRegistrationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expert Registration')),
      body: const Center(child: Text('Registration Form - Counsellor / Doctor / Lawyer / Teacher / Sign Language / Wildlife / NGO\nWith + Sign - Onboard Experts')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, // TODO: Add New Expert Form +
        child: const Icon(Icons.add),
      ),
    );
  }
}
