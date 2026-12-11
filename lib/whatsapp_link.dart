// lib/whatsapp_link.dart - KavachVerse V8.0 ULTIMATE
// Auto WhatsApp Link to Family - WhatsApp Business API
import 'package:flutter/material.dart';

class WhatsAppLinkScreen extends StatelessWidget {
  const WhatsAppLinkScreen({super.key});

  // TODO: Add your WhatsApp Business API Key here - Backend
  // String apiKey = 'YOUR_WHATSAPP_BUSINESS_API_KEY';
  // String phoneId = 'YOUR_PHONE_NUMBER_ID';

  void sendAutoWhatsApp(String type) {
    // TODO: Backend Call:
    // 1. SOS -> "SOS - [Name] needs help. Location: [Map Link]. Blood: O+. Hospital: [Name]"
    // 2. Medicine -> "Papa's BP tablet pending. Please remind."
    // 3. Yatra -> "Satish started Yatra. Reached Nashik. Safe."
    // 4. Daily Safe 9 PM -> "Today I am Safe. Location: Home."
    // 5. Child School -> "Child reached school safely at 8:02 AM."
    // AI writes in Family's Mother Tongue. No duplicate messages.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auto WhatsApp Link')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Family Kavach WhatsApp Group - Auto Created',
              style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => sendAutoWhatsApp('SOS'), child: const Text('TEST SOS WHATSAPP')),
            ElevatedButton(onPressed: () => sendAutoWhatsApp('Medicine'), child: const Text('TEST MEDICINE WHATSAPP')),
            ElevatedButton(onPressed: () => sendAutoWhatsApp('Yatra'), child: const Text('TEST YATRA WHATSAPP')),
            const SizedBox(height: 20),
            const Text('Works even if family has NO App.\nAI decides Mother -> Wife -> Brother.\nNo manual forwarding.'),
          ],
        ),
      ),
    );
  }
}
