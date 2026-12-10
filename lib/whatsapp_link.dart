// KAVACHVERSE V8.0 - WhatsApp Auto-Link + Family Group
import 'package:flutter/material.dart';

class WhatsAppLinkScreen extends StatelessWidget {
  const WhatsAppLinkScreen({super.key});

  void createFamilyGroup() {
    debugPrint("WhatsApp: Creating Family Group - Invite Link Sent to Family");
    debugPrint("WhatsApp Template: SOS - Silent SOS / Active Siren + Strobe - Location - Blood Group");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('WhatsApp Family Link'), backgroundColor: Colors.black),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('WhatsApp Family Alerts - Auto', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Family Group auto-created via invite link. Members tap to join. If no WhatsApp, SMS / IVR Call auto-sent. Up to 8 members per group via Business API.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 16),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.symmetric(vertical: 14, horizontal: 30)), onPressed: createFamilyGroup, child: Text('🟢 Create Family WhatsApp Group')),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () => debugPrint("Test SOS WhatsApp Sent: Silent SOS - Location - Blood O+"), child: Text('Test: Send SOS WhatsApp')),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () => debugPrint("Test: Reached Safely WhatsApp Sent"), child: Text('Test: Reached Safely')),
            SizedBox(height: 16),
            Text('All SOS messages clearly say: Silent SOS OR Active Siren + Strobe', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
