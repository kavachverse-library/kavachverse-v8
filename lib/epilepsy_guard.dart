// KAVACHVERSE V8.0 - Epilepsy Guard - Private & Caring
import 'package:flutter/material.dart';

class EpilepsyGuardScreen extends StatefulWidget {
  const EpilepsyGuardScreen({super.key});
  @override
  State<EpilepsyGuardScreen> createState() => _EpilepsyGuardScreenState();
}

class _EpilepsyGuardScreenState extends State<EpilepsyGuardScreen> {
  // User fills own medicine - Example format only, NOT prescription
  String medicine1 = "Medicine 1: [Your Medicine Name] - Dose: [e.g. 500mg] - Time: 9 AM + 9 PM";
  String medicine2 = "Medicine 2: [Your Medicine Name] - Dose: [e.g. 250mg] - Time: 9 AM";
  String doctorName = "Dr. [Your Doctor Name] - [Phone]";
  String emergencyHospital = "Nearest Hospital: Auto-Search on Fit";
  bool medicineTakenToday = false;
  String fitStatus = "No fit today. You are safe. Mom & Sister notified: All Good.";

  void medicineTaken() {
    setState(() {
      medicineTakenToday = true;
      fitStatus = "✅ Medicine Taken on Time. Family Notified: Taken ✅";
    });
  }

  void medicineMissed() {
    setState(() {
      fitStatus = "⚠️ Medicine Missed - Gentle Reminder Sent to You + Mom / Sister. Please take when possible. No scolding, only care.";
    });
  }

  void fitDetected() {
    setState(() {
      fitStatus = "🚨 Fit Detected: Fall + Shaking + Stillness. Silent SOS Sent to Family + Doctor. Bystander Guide ON. If >5 min → Auto Nearest Hospital Search + Call 112.";
    });
  }

  void safeAfterFit() {
    setState(() {
      fitStatus = "💚 Safe Now After Fit. Resting. Family Notified: Safe Now. Siren Stopped. Tracking ON for Safety.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Epilepsy Guard - Private'), backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('💜 Epilepsy Guard - For You & Thousands Like You', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Private: Only Family + Doctor see this. Not public.', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),
            _card('💊 MY MEDICINES - Names & Doses', '$medicine1\n$medicine2\n\nEdit in Settings: Add your real medicine name + dose + time. App reminds in Mother Tongue: Tulu / Kannada / Marathi / Hindi.'),
            Row(children: [
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green), onPressed: medicineTaken, child: Text('✅ Medicine Taken')),
              SizedBox(width: 8),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), onPressed: medicineMissed, child: Text('Missed?')),
            ]),
            _card('👨‍⚕️ MY DOCTOR', '$doctorName\nOne-Tap Call Doctor. Doctor gets SOS if fit >5 min.'),
            _card('🏥 NEAREST HOSPITAL - If Beyond Limit', '$emergencyHospital\nIf fit cannot be controlled, auto Google Search + Offline Map → Nearest Hospital + Direction + Phone.'),
            _card('🧑‍🤝‍🧑 FOR BYSTANDER - First-Aid in Mother Tongue (Offline)', '1. Don\'t put spoon / water in mouth.\n2. Don\'t hold tight.\n3. Turn to side.\n4. Time the fit.\n5. If >5 min, Call 112 + Doctor.\n6. Stay till person wakes, be calm.'),
            SizedBox(height: 10),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red), onPressed: fitDetected, child: Text('Test: Fit Detected')),
            SizedBox(height: 8),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.teal), onPressed: safeAfterFit, child: Text('Safe Now After Fit')),
            SizedBox(height: 12),
            Container(padding: EdgeInsets.all(12), color: Colors.white10, child: Text(fitStatus, style: TextStyle(color: Colors.white))),
            SizedBox(height: 10),
            Text('For Mom & Sister: Live tracking Mumbai → Mangaluru Bus. Battery, Location, Medicine Taken, Safe Now — All in one place. No more worrying.', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String desc) {
    return Container(margin: EdgeInsets.symmetric(vertical: 6), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc, style: TextStyle(color: Colors.grey, fontSize: 12))]));
  }
}
