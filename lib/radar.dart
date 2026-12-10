// Kavach Radar - Predator Thermal + Aircraft Sweep - Night Trekkers
import 'package:flutter/material.dart';
import 'dart:math' as math;

class RadarScreen extends StatefulWidget {
  const RadarScreen({super.key});
  @override
  State<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool danger = false;
  bool predatorMode = true; // TRUE = Predator Thermal, FALSE = Aircraft Radar
  double animalDistance = 50; // meters

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: predatorMode ? Color(0xFF0A2A0A) : Colors.black, // Predator Green Dark
      appBar: AppBar(
        title: Text(predatorMode ? 'PREDATOR RADAR - Thermal' : 'AIRCRAFT RADAR - Sweep'),
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          SizedBox(height: 12),
          // Status Bar - Like Predator HUD
          Container(
            padding: EdgeInsets.all(10),
            color: Colors.black54,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(danger ? '⚠️ ANIMAL NEAR' : '✅ ALL CLEAR', style: TextStyle(color: danger ? Colors.red : Colors.green, fontWeight: FontWeight.bold)),
                Text(danger ? '${animalDistance.toInt()}m Away' : 'Scanning...', style: TextStyle(color: Colors.white)),
                Text('🌡️ THERMAL ON', style: TextStyle(color: Colors.amber, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(height: 10),
          // Radar Circle - Both Modes Together
          SizedBox(
            width: 300, height: 300,
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => CustomPaint(
                painter: KavachRadarPainter(_ctrl.value, danger, predatorMode),
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            predatorMode
              ? 'PREDATOR MODE: Green = Jungle, Red Dot = Heat / Animal'
              : 'AIRCRAFT MODE: Sweep = 360° Scan, Dot = Movement',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 12, fontFamily: 'Arial'),
          ),
          SizedBox(height: 16),
          // Controls - All Together
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: predatorMode ? Colors.green : Colors.grey),
                onPressed: () => setState(() => predatorMode = !predatorMode),
                child: Text(predatorMode ? 'Switch to Aircraft' : 'Switch to Predator'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => setState(() { danger = !danger; animalDistance = danger ? 45 : 50; }),
                child: Text(danger ? 'Clear Danger' : 'Test: Animal Near'),
              ),
            ],
          ),
          SizedBox(height: 12),
          // Action Buttons - When Danger
          if (danger)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () { /* startSiren() */ }, child: Text('🚨 SIREN')),
                ElevatedButton(onPressed: () { /* toggleTorch() */ }, child: Text('🔦 LIGHT')),
                ElevatedButton(onPressed: () { /* SOS */ }, child: Text('🆘 SOS')),
              ],
            ),
          SizedBox(height: 10),
          Text('Uses: Mic + Motion + GPS + Camera Thermal Filter. Like Arnold Predator Movie.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

class KavachRadarPainter extends CustomPainter {
  final double sweep; final bool danger; final bool predatorMode;
  KavachRadarPainter(this.sweep, this.danger, this.predatorMode);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    // Outer Circle
    final circlePaint = Paint()..color = predatorMode ? Colors.green.withOpacity(0.5) : Colors.green.withOpacity(0.3)..style = PaintingStyle.stroke..strokeWidth = 2;
    for (double r = 50; r <= 150; r += 50) {
      canvas.drawCircle(center, r, circlePaint);
    }
    // Cross Lines
    canvas.drawLine(Offset(center.dx - 150, center.dy), Offset(center.dx + 150, center.dy), circlePaint);
    canvas.drawLine(Offset(center.dx, center.dy - 150), Offset(center.dx, center.dy + 150), circlePaint);

    // Aircraft Sweep Line
    final angle = sweep * 2 * math.pi;
    final sweepPaint = Paint()..color = Colors.green..strokeWidth = 3;
    canvas.drawLine(center, center + Offset(math.cos(angle) * 150, math.sin(angle) * 150), sweepPaint);

    // Center - You (Trekker)
    canvas.drawCircle(center, 8, Paint()..color = Colors.blue);
    canvas.drawCircle(center, 14, Paint()..color = Colors.white..style = PaintingStyle.stroke);

    // Danger - Predator Thermal Heat Dot
    if (danger) {
      // Heat Glow - Red + Orange
      canvas.drawCircle(center + Offset(80, -60), 22, Paint()..color = Colors.red.withOpacity(0.3));
      canvas.drawCircle(center + Offset(80, -60), 12, Paint()..color = Colors.red);
      canvas.drawCircle(center + Offset(80, -60), 5, Paint()..color = Colors.yellow);
      // Distance Ring
      canvas.drawCircle(center + Offset(80, -60), 30, Paint()..color = Colors.red..style = PaintingStyle.stroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}
