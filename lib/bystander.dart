// KAVACHVERSE V8.0 - Bystander & Low-Network Survival
// Zero-Unlock Bystander Screen + Reached Safely + SMS-to-Map Fallback
import 'package:flutter/material.dart';

class BystanderScreen extends StatelessWidget {
  const BystanderScreen({super.key});

  // --- MOCK DATA - Replace with Real User Data from Kavach ID + Firebase ---
  final String userName = "Satish Puthran";
  final String bloodGroup = "O+";
  final String allergies = "Penicillin, Peanuts";
  final String emergencyContact = "+91 98XXX XXXXX"; // Family - Replace with real
  final String nearestHospital = "Nashik Civil Hospital - 2.3 km";
  final String nearestPolice = "Nashik Police Post - 1.1 km";
  final double battery = 42; // %
  final String lastLocation = "Kasara Ghat, Nashik - Plus Code: 7JFG+2X";
  final String timestamp = "10 Dec 2026, 11:30 AM";

  // 1. One-Tap Reached Safely - Closes Trip Timer + WhatsApp Calm Update
  void reachedSafely(BuildContext context) {
    sendWhatsApp("Reached Safely ✅ - $userName reached safely at $timestamp. Location: $lastLocation. Trip timer closed. No need to worry. Thank you.");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Reached Safely sent to Family on WhatsApp ✅'), backgroundColor: Colors.green),
    );
  }

  // 2. SMS-to-Map Fallback - When Data = 2G / Zero
  void sendSMSFallback() {
    // Compressed SMS Payload - Works on 2G / No Data
    String smsPayload =
        "KAVACH SOS | $userName | Blood:$bloodGroup | Allergy:$allergies | "
        "Loc:$lastLocation | Battery:$battery% | Time:$timestamp | "
        "Map:https://maps.google.com/?q=19.99,73.78";
    // In real app: Use telephony / sms plugin to send to Family + 112
    debugPrint("SMS FALLBACK SENT: $smsPayload");
  }

  void sendWhatsApp(String msg) {
    // Connect to WhatsApp Business API in backend
    debugPrint("WhatsApp: $msg");
  }

  void callFamily() {
    debugPrint("Calling Family: $emergencyContact");
  }

  void call112() {
    debugPrint("Calling 112");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // High Contrast for Bystander in Sunlight
      appBar: AppBar(
        title: Text('HELP - BYSTANDER SCREEN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top - Person Needs Help
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              color: Colors.red.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('⚠️ THIS PERSON NEEDS HELP', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                  SizedBox(height: 4),
                  Text(userName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('If unconscious, please call Family / 112 below. Do not move if spinal injury.', style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Medical - Bilingual - English + Hindi/Marathi
            Text('🩸 MEDICAL - चिकित्सा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _infoRow('Blood Group / रक्त समूह', bloodGroup, Colors.red),
            _infoRow('Allergies / एलर्जी', allergies, Colors.orange),
            _infoRow('Battery / बैटरी', '$battery%', Colors.blue),
            _infoRow('Last Location', lastLocation, Colors.black),
            _infoRow('Time', timestamp, Colors.black),
            SizedBox(height: 16),

            // Nearest Help
            Text('🏥 NEAREST HELP - नजदीकी मदद', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _infoRow('Hospital / अस्पताल', nearestHospital, Colors.green),
            _infoRow('Police / पुलिस', nearestPolice, Colors.blue),
            SizedBox(height: 20),

            // One-Tap Call Buttons - Big for Bystander
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.symmetric(vertical: 16)),
                onPressed: callFamily,
                child: Text('📞 CALL FAMILY - परिवार को कॉल करें', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: EdgeInsets.symmetric(vertical: 16)),
                onPressed: call112,
                child: Text('🚨 CALL 112 - आपातकालीन कॉल', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 10),

            // Reached Safely - For Owner
            Text('For Owner Only:', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: EdgeInsets.symmetric(vertical: 14)),
                onPressed: () => reachedSafely(context),
                child: Text('✅ REACHED SAFELY - I AM SAFE', style: TextStyle(fontSize: 16)),
              ),
            ),
            Text('Closes trip timer + Sends calm WhatsApp to Family. One Tap.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
            SizedBox(height: 16),

            // SMS Fallback - Low Network
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 14)),
                onPressed: sendSMSFallback,
                child: Text('📩 SEND SMS FALLBACK - No Data / 2G Mode', style: TextStyle(color: Colors.black)),
              ),
            ),
            Text('Sends: Coordinates + Plus-Code + Battery% + Timestamp via SMS. Works when WhatsApp / Data fails.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
            SizedBox(height: 20),
            Center(child: Text('KavachVerse V8.0 | Har Yatra Surakshit | 🇮🇳 Made In India', style: TextStyle(color: Colors.grey, fontSize: 11))),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          SizedBox(width: 10),
          Expanded(child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}
