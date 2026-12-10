// KAVACHVERSE V8.0 - Blue Dot Family Tracking - 3 States
import 'package:flutter/material.dart';

class BlueDotScreen extends StatefulWidget {
  const BlueDotScreen({super.key});
  @override
  State<BlueDotScreen> createState() => _BlueDotScreenState();
}

class _BlueDotScreenState extends State<BlueDotScreen> {
  String dotState = "LIVE"; // LIVE / RELAYED / OFFLINE
  int battery = 78;
  String lastPing = "Now";

  void changeState(String s) => setState(() { dotState = s; lastPing = DateTime.now().toString().substring(11, 16); });

  @override
  Widget build(BuildContext context) {
    Color dotColor = dotState == "LIVE" ? Colors.blue : dotState == "RELAYED" ? Colors.amber : Colors.grey;
    String dotLabel = dotState == "LIVE" ? "Live Blue Dot - Real Time" : dotState == "RELAYED" ? "Relayed Dot - Via Nearby Kavach Node" : "Last-Known Dot - Offline Recording ON, Will Auto-Sync";
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Family Map - Blue Dot'), backgroundColor: Colors.black),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Map Mock - Blue Dot
            Container(width: 280, height: 280, decoration: BoxDecoration(color: Colors.white10, border: Border.all(color: Colors.white24), borderRadius: BorderRadius.circular(16)), child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 30, height: 30, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3))),
              SizedBox(height: 8),
              Text('Satish - $dotState', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('Battery: $battery% | Last Ping: $lastPing', style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text('Speed: 45 km/h | Direction: Nashik', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ]))),
            SizedBox(height: 12),
            Text(dotLabel, textAlign: TextAlign.center, style: TextStyle(color: dotColor, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text('Golden Rule: No Data = No Live Push. Phone records breadcrumbs via GPS/NavIC + Barometer, syncs on reconnect. Relay via BLE / Edge Gateway / SMS.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
            SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ElevatedButton(onPressed: () => changeState("LIVE"), child: Text('Live')),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.amber), onPressed: () => changeState("RELAYED"), child: Text('Relayed')),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.grey), onPressed: () => changeState("OFFLINE"), child: Text('Offline')),
            ]),
            SizedBox(height: 10),
            Text('Family can open via WhatsApp / SMS Zero-App Web Link. Pause / Consent controls included.', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
