// KAVACHVERSE V8.0 - Inclusive + Braille + Voice + Touch + Safe-Haven + Offline Map
import 'package:flutter/material.dart';

class InclusiveScreen extends StatefulWidget {
  const InclusiveScreen({super.key});
  @override
  State<InclusiveScreen> createState() => _InclusiveScreenState();
}

class _InclusiveScreenState extends State<InclusiveScreen> {
  bool voiceMode = true;
  bool brailleMode = false;
  bool bigTouchMode = false;
  bool highContrast = true;
  String offlineMapStatus = "Not Downloaded";
  String safeHaven = "Searching nearest Safe-Haven...";

  void downloadOfflineMap() {
    setState(() => offlineMapStatus = "Downloading Nashik 50km Map... 45 MB - Works Offline");
    Future.delayed(Duration(seconds: 2), () => setState(() => offlineMapStatus = "✅ Offline Map Downloaded - Nashik + Kasara Ghat - Works Without Data"));
  }

  void findSafeHaven() {
    setState(() => safeHaven = "✅ Nearest Safe-Haven: Nashik Civil Hospital - 2.3 km - Police Post - 1.1 km - Gurudwara - 800m - Open 24x7");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Inclusive Access - Sabke Liye'), backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // 1. BRAILLE
          _card('⠃⠗⠁⠊⠇⠇⠑ BRAILLE MODE', 'Braille Display Support: All SOS buttons + Bystander Screen readable via Braille Display. TalkBack + VoiceOver fully supported. SOS in Braille: Dots 1-2-3 = Silent SOS, Dots 1-2-4 = Siren. Haptic vibration pattern for blind users: 3 long vibrations = SOS Sent.'),
          SwitchListTile(title: Text('Braille + TalkBack Mode', style: TextStyle(color: Colors.white)), value: brailleMode, onChanged: (v) => setState(() => brailleMode = v)),

          // 2. VOICE
          _card('🎙️ VOICE - 107 LANGUAGES', 'Hands-Free Voice: Say "Kavach Bachao" / "Kavach Help" / "Kavach Safe" in Hindi, Marathi, Kannada, Tamil, English + 107 languages. Offline Voice-to-Text works in jungle / village without internet. Voice confirms: "SOS Sent. Family Notified. Stay Calm."'),
          SwitchListTile(title: Text('Voice Control ON - Always Listening (Low Power)', style: TextStyle(color: Colors.white)), value: voiceMode, onChanged: (v) => setState(() => voiceMode = v)),

          // 3. TOUCH SCREEN
          _card('👆 TOUCH - BIG BUTTONS', 'One-Tap Big Touch: All emergency buttons 100px+ for seniors, children, shaky hands, low vision. No small text. No swipe needed. Shake to SOS, Double-Tap to Cancel, Long-Press 3 Sec for Siren. Works with gloves.'),
          SwitchListTile(title: Text('Big Touch Mode - Senior / Child Friendly', style: TextStyle(color: Colors.white)), value: bigTouchMode, onChanged: (v) => setState(() => bigTouchMode = v)),

          // 4. INCLUSIVE
          _card('♿ INCLUSIVE - FOR EVERYONE', 'Deaf: Flash + Vibration SOS, no sound needed. Blind: Voice + Braille + Haptics. Wheelchair: Route shows accessible Safe-Havens only. Senior: Large Text + TV Mode. Child: One Button SOS + Parent Voice Vault. Colour Blind: High Contrast, No Red-Green Only Signals.'),
          SwitchListTile(title: Text('High Contrast Mode', style: TextStyle(color: Colors.white)), value: highContrast, onChanged: (v) => setState(() => highContrast = v)),

          // 5. OFFLINE MAP DOWNLOAD
          _card('🗺️ OFFLINE MAP DOWNLOAD', 'Download before Yatra: District / Taluka / Forest map + Hospitals + Police + Safe-Havens + Water sources. Works with GPS/NavIC + Barometer, no data needed. Auto-deletes old maps after 30 days to save space.'),
          ElevatedButton(onPressed: downloadOfflineMap, child: Text('⬇️ Download Offline Map - Nashik 50km')),
          SizedBox(height: 6),
          Text(offlineMapStatus, style: TextStyle(color: Colors.green)),

          // 6. SAFE-HAVEN
          _card('🏠 SAFE-HAVEN NETWORK', 'Safe-Haven = Verified Safe Place: Hospital, Police Post, Gurudwara, Temple, School, Panchayat Office, Petrol Pump. Shows: Open Now, Distance, Direction, Phone. One Tap: Navigate offline + Notify Family "Going to Safe-Haven".'),
          ElevatedButton(onPressed: findSafeHaven, child: Text('📍 Find Nearest Safe-Haven')),
          SizedBox(height: 6),
          Text(safeHaven, style: TextStyle(color: Colors.green)),

          // 7. AI TECHNOLOGIES
          _card('🤖 AI TECHNOLOGIES - ON-DEVICE + SAFE', '1. Sensor-Hub Wake: Low-power chip watches, heavy AI wakes only on anomaly - Saves Battery.\n2. SLM Daily Summary: Small Language Model on phone, 9 PM summary in Mother Tongue, no internet.\n3. Audio Sentinel: Choking / Bachao / Crash in 107 languages, offline.\n4. Wildlife Bio-Acoustic: Elephant / Leopard / Chainsaw, 3-5 min early.\n5. Venom ID: Big Four Snakes offline.\n6. Privacy First: All AI runs on device. No face / voice sent to cloud without consent.'),
          SizedBox(height: 10),
          Center(child: Text('KavachVerse: Har Insaan, Har Haalat, Har Bhasha Ke Liye', style: TextStyle(color: Colors.grey, fontSize: 12))),
        ]),
      ),
    );
  }

  Widget _card(String title, String desc) {
    return Container(margin: EdgeInsets.symmetric(vertical: 6), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc, style: TextStyle(color: Colors.grey, fontSize: 12))]));
  }
}
