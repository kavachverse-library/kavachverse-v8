// KAVACHVERSE V8.0 - Conditional Police / Deterrent Siren
// Shakti Kavach & Sense Shield - Silent Default
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:torch_light/torch_light.dart';

class SirenScreen extends StatefulWidget {
  const SirenScreen({super.key});
  @override
  State<SirenScreen> createState() => _SirenScreenState();
}

class _SirenScreenState extends State<SirenScreen> {
  final player = AudioPlayer();
  bool isSirenOn = false;
  bool isSilentSOS = true; // DEFAULT = Silent SOS - Never loud by default
  bool isStrobeOn = false;
  bool isGraceCountdown = false;
  int graceSeconds = 15;
  bool isDuressMode = false; // Decoy / Duress PIN used = Stay Silent
  String whatsappTag = "Silent SOS";

  // 1. START - Always starts with Grace Countdown
  void startSOS({bool wantLoudSiren = false}) async {
    setState(() {
      isGraceCountdown = true;
      graceSeconds = 15;
      isSilentSOS = !wantLoudSiren;
      whatsappTag = wantLoudSiren ? "Active Siren + Strobe" : "Silent SOS";
    });

    // 10-15 Sec Grace Countdown - Gentle Vibration + Tap to Cancel
    for (int i = 15; i > 0; i--) {
      if (!isGraceCountdown) return; // Cancelled
      await Future.delayed(Duration(seconds: 1));
      if (mounted) setState(() => graceSeconds = i - 1);
    }

    if (!mounted) return;
    setState(() => isGraceCountdown = false);

    // After Grace - Send SOS
    sendWhatsAppSOS();

    // Only if user explicitly wanted loud + NOT Duress Mode
    if (wantLoudSiren && !isDuressMode) {
      startLoudSiren();
    } else {
      // Silent SOS - No sound, No strobe, Only WhatsApp + Tracking
      setState(() => isSilentSOS = true);
    }
  }

  // 2. Loud Siren + Strobe - Manual Only
  void startLoudSiren() async {
    setState(() { isSirenOn = true; isStrobeOn = true; whatsappTag = "Active Siren + Strobe"; });
    await player.setReleaseMode(ReleaseMode.loop);
    await player.play(AssetSource('sounds/police_siren.mp3'));
    // Strobe Loop
    while (isStrobeOn && mounted) {
      try { await TorchLight.enableTorch(); } catch (_) {}
      await Future.delayed(Duration(milliseconds: 300));
      try { await TorchLight.disableTorch(); } catch (_) {}
      await Future.delayed(Duration(milliseconds: 300));
    }
    // Auto Stop 60 Sec
    Future.delayed(Duration(seconds: 60), () => stopSiren());
  }

  void stopSiren() async {
    setState(() { isSirenOn = false; isStrobeOn = false; });
    await player.stop();
    try { await TorchLight.disableTorch(); } catch (_) {}
  }

  // 3. Instant Mute Switch - Always visible when siren on
  void muteSiren() async {
    setState(() { isSirenOn = false; isStrobeOn = false; isSilentSOS = true; whatsappTag = "Silent SOS - Muted by User"; });
    await player.stop();
    try { await TorchLight.disableTorch(); } catch (_) {}
    sendWhatsAppMessage("Muted Siren - Now Silent SOS. Still tracking.");
  }

  // 4. False Alarm - One Tap
  void falseAlarm() {
    setState(() { isGraceCountdown = false; isSirenOn = false; isStrobeOn = false; });
    player.stop();
    sendWhatsAppMessage("False Alarm — All Good. Sorry, accidental tap. I am Safe. Please ignore previous SOS.");
  }

  // 5. Safe Now / Resolved - Closure Loop
  void safeNow() {
    stopSiren();
    setState(() { isGraceCountdown = false; });
    sendWhatsAppMessage("Safe Now / Resolved. Siren stopped, tracking stopped. Thank you. I am safe.");
  }

  // 6. Decoy / Duress PIN - Appears to clear alarm, but keeps silent SOS running
  void enterDuressPIN() {
    setState(() { isDuressMode = true; isSirenOn = false; isStrobeOn = false; isSilentSOS = true; whatsappTag = "Silent SOS - Duress PIN"; });
    player.stop();
    // Secretly continues: Audio capture + Blue Dot + WhatsApp Silent
    sendWhatsAppSOS(); // Silent, no sound on phone
  }

  // 7. WhatsApp SOS - Tag shows Silent vs Loud
  void sendWhatsAppSOS() {
    // Connect to WhatsApp Business API / SMS Fallback in backend
    // Message: "SOS - [Name] - $whatsappTag - Location: [Map Link] - Blood: O+ - Allergy: Penicillin"
    debugPrint("WhatsApp SOS Sent: $whatsappTag");
  }

  void sendWhatsAppMessage(String msg) {
    debugPrint("WhatsApp: $msg");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Shakti Kavach - Siren'), backgroundColor: Colors.black),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Status Tag
            Text(whatsappTag, style: TextStyle(color: isSilentSOS ? Colors.green : Colors.red, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(isDuressMode ? 'Duress Mode Active - Silent Tracking ON' : 'Default: Silent SOS - Safe for Hiding', style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 30),

            // Grace Countdown UI
            if (isGraceCountdown)
              Column(
                children: [
                  Text('SOS in $graceSeconds sec...', style: TextStyle(color: Colors.amber, fontSize: 28, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Tap to Cancel if False Alarm', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 10),
                  ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green), onPressed: falseAlarm, child: Text('TAP TO CANCEL - False Alarm')),
                ],
              ),

            if (!isGraceCountdown) ...[
              // Silent SOS Button - Default, Safe
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: EdgeInsets.symmetric(horizontal: 30, vertical: 16)),
                onPressed: () => startSOS(wantLoudSiren: false),
                child: Text('🤫 SILENT SOS (Default)', style: TextStyle(fontSize: 16)),
              ),
              SizedBox(height: 16),
              // Loud Siren Button - Hold 3 Sec
              GestureDetector(
                onLongPress: () => startSOS(wantLoudSiren: true),
                child: Container(
                  padding: EdgeInsets.all(28),
                  decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  child: Text('🚨 SIREN\nHOLD 3 SEC', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              Text('Loud Siren + Strobe - Only on Manual Hold', style: TextStyle(color: Colors.grey, fontSize: 11)),
              SizedBox(height: 16),
              // Duress PIN Button - For Coercion
              TextButton(onPressed: enterDuressPIN, child: Text('Enter Duress PIN (If Forced)', style: TextStyle(color: Colors.orange))),
            ],

            // When Siren ON - Show Mute + Safe Now
            if (isSirenOn) ...[
              SizedBox(height: 20),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), onPressed: muteSiren, child: Text('🔇 INSTANT MUTE - Go Silent')),
            ],
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green), onPressed: falseAlarm, child: Text('False Alarm - All Good')),
                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.teal), onPressed: safeNow, child: Text('Safe Now / Resolved')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
