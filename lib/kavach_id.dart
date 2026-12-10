// KAVACHVERSE V8.0 - Kavach ID - Digital Safety Card
import 'package:flutter/material.dart';

class KavachIDScreen extends StatelessWidget {
  const KavachIDScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('My Kavach ID'), backgroundColor: Colors.black),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('KAVACHVERSE ID', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)), Text('🇮🇳 Made In India', style: TextStyle(fontSize: 11))]),
              SizedBox(height: 10),
              Text('Satish Puthran', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Blood: O+ | Allergy: Penicillin, Peanuts', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              Text('Emergency: +91 98XXX XXXXX (Family)', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Medicine: BP 10 AM | Language: Tulu, Kannada, Marathi, Hindi'),
              SizedBox(height: 10),
              Text('QR - Bystander Scan → Shows Medical + Contact (No Unlock Needed)', style: TextStyle(color: Colors.grey, fontSize: 11)),
              SizedBox(height: 8),
              Container(height: 80, color: Colors.black12, child: Center(child: Text('⬛ QR CODE HERE ⬛', style: TextStyle(fontWeight: FontWeight.bold)))),
              SizedBox(height: 8),
              Text('Logo: Designed & Copyrighted by © Munazza Khan', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
            ])),
            SizedBox(height: 16),
            ElevatedButton(onPressed: () => debugPrint("Kavach ID Shared via WhatsApp / Printed Card"), child: Text('Share / Print Kavach ID Card')),
            Text('Show on Lock Screen + Wallet Card + QR for Bystander', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
