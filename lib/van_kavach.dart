// KAVACHVERSE V8.0 - Van / Jungle Kavach Upgrades
import 'package:flutter/material.dart';

class VanKavachScreen extends StatefulWidget {
  const VanKavachScreen({super.key});
  @override
  State<VanKavachScreen> createState() => _VanKavachScreenState();
}

class _VanKavachScreenState extends State<VanKavachScreen> {
  bool survivalMode = false;
  String wildlifeAlert = "Scanning... No animal near. All Clear.";
  bool isRangerCheckIn = false;

  void simulateElephant() => setState(() => wildlifeAlert = "🐘 ELEPHANT CALL DETECTED - 400m - 4 Mins Early Warning - Avoid Path, Stay Silent");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Van Kavach - Jungle / Forest'), backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(padding: EdgeInsets.all(12), color: Colors.green.shade900, child: Text(wildlifeAlert, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            SizedBox(height: 10),
            Row(children: [
              ElevatedButton(onPressed: simulateElephant, child: Text('Test: Elephant')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => setState(() => wildlifeAlert = "🐅 BIG CAT ALARM - Langur / Deer Call - Leopard Near"), child: Text('Test: Leopard')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => setState(() => wildlifeAlert = "🪓 CHAINSAW / GUNSHOT - Alert Forest Post"), child: Text('Test: Chainsaw')),
            ]),
            SizedBox(height: 16),
            _card('🐍 Venom Identifier - Offline', 'Camera AI flags Big Four: Cobra, Krait, Russell Viper, Saw-Scaled Viper + Toxic Plants + Nearest ASV Hospital offline.'),
            _card('🧭 Inertial Backtrack', 'Drops breadcrumb every 20m in dense canopy where GPS weak. Reverse direction + elevation guide back.'),
            _card('🌊 Flash Flood / Landslide / Fire', 'Barometer drop + Slope data + Mesh / LoRa from Forest Post → Warn before towers fail.'),
            _card('🚧 Human-Wildlife Geo-Fence', 'Elephant / Leopard near village edge → Instant alert to Farmers to avoid path at Dusk / Dawn.'),
            _card('🔋 5-Day Survival Battery', 'High-contrast low-power display, stops non-essential radios, keeps GPS + Mesh / Beacon for Search & Rescue.'),
            _card('🌌 Celestial Compass', 'Sun / Moon + Magnetometer + Cached elevation → Points to downhill water, forest road, settlement without maps.'),
            _card('🐄 Livestock Perimeter Guard', 'Offline acoustic + motion on field sensor → Elephant / Boar / Leopard at night → Local alarm + Mesh alert.'),
            _card('⚡ Lightning / Cloudburst Estimator', 'Barometer drop + Flash-to-Bang timing → Storm distance in hills offline.'),
            _card('📋 Ranger Check-In / Check-Out', 'Logs entry, group size, blood groups, planned exit at Forest Gate offline. Overdue by sunset → Alert with last Blue Dot.'),
            _card('🌡️ Hypothermia / Heatstroke Coach', 'Altitude + Micro-climate + Exertion → Mother-tongue hydration / rest guidance.'),
            SizedBox(height: 12),
            SwitchListTile(title: Text('5-Day Survival Battery Mode', style: TextStyle(color: Colors.white)), value: survivalMode, onChanged: (v) => setState(() => survivalMode = v)),
            SwitchListTile(title: Text('Ranger Check-In Active', style: TextStyle(color: Colors.white)), value: isRangerCheckIn, onChanged: (v) => setState(() => isRangerCheckIn = v)),
            Center(child: Text('Van Kavach: Forest + Wildlife + Off-Grid - Like Aircraft + Predator', style: TextStyle(color: Colors.grey, fontSize: 11))),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String desc) {
    return Container(margin: EdgeInsets.symmetric(vertical: 6), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc, style: TextStyle(color: Colors.grey, fontSize: 12))]));
  }
}
