// KAVACHVERSE V8.0 - Sense Shield Upgrades
import 'package:flutter/material.dart';

class SenseShieldScreen extends StatefulWidget {
  const SenseShieldScreen({super.key});
  @override
  State<SenseShieldScreen> createState() => _SenseShieldScreenState();
}

class _SenseShieldScreenState extends State<SenseShieldScreen> {
  bool deadManOn = false;
  int deadManMins = 30;
  String lastHeard = "Listening... Bachao / Help / Amma in 107 Languages";
  bool antiSnatchOn = false;

  void triggerDistress(String type) {
    setState(() => lastHeard = "Distress Detected: $type - Silent SOS Sent");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Sense Shield - Personal Safety'), backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🎤 Audio Distress Sentinel', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text(lastHeard, style: TextStyle(color: Colors.grey)),
            Row(children: [
              ElevatedButton(onPressed: () => triggerDistress("Bachao"), child: Text('Test: Bachao')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => triggerDistress("Glass Break / Crash"), child: Text('Test: Crash')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => triggerDistress("Choking / Wheezing"), child: Text('Test: Choking')),
            ]),
            SizedBox(height: 16),
            Text('⏱️ Dead-Man Switch - Solo Travel', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SwitchListTile(title: Text('Dead-Man Timer: $deadManMins min', style: TextStyle(color: Colors.white)), value: deadManOn, onChanged: (v) => setState(() => deadManOn = v)),
            Text('If you do not confirm safety in $deadManMins min, escalates to Family + 112.', style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 16),
            Text('🛡️ Anti-Snatch & Force-Shutdown Lock', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SwitchListTile(title: Text('Lock Power Menu during SOS + Continue GPS + Beacon', style: TextStyle(color: Colors.white)), value: antiSnatchOn, onChanged: (v) => setState(() => antiSnatchOn = v)),
            SizedBox(height: 8),
            _card('🚕 Cab Auto-Audit', 'Scan Number Plate / Driver Badge / QR offline → Saved to Black Box. Route deviation alert if diverted.'),
            _card('🫁 Submersion / Drowning Sensor', 'Barometer spike + Altitude drop → Last coordinates before signal loss.'),
            _card('👥 Crowd Crush / Stampede Detector', 'Detects sway + compression + stumble gait in Mela / Station. Warns early.'),
            _card('💊 Medicine Guard', 'Links Medicine + Sense Shield: Dizziness / Stillness within 2 hrs of BP / Sugar dose → Alert Family.'),
            _card('🎭 Decoy / Duress PIN', 'Secondary PIN looks like alarm cleared, but Silent SOS + Audio + Tracking keep running.'),
            _card('🔊 Rescue Whistle + Morse Strobe', 'High-pitch / Ultrasonic signal + Flash Morse when trapped in rubble / dark, saves battery.'),
            _card('🩹 Offline First-Aid Voice Coach', 'Snakebite / Heart / Bleeding / Burn / Seizure → Offline voice guide in Mother Tongue + Kavach ID on Lock Screen.'),
            SizedBox(height: 10),
            Center(child: Text('Sense Shield: Urban + Transit + Medical - All in One', style: TextStyle(color: Colors.grey, fontSize: 11))),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String desc) {
    return Container(margin: EdgeInsets.symmetric(vertical: 6), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc, style: TextStyle(color: Colors.grey, fontSize: 12))]));
  }
}
