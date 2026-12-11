import 'package:flutter/material.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int logoIndex = 0; // 0=KavachVerse, 1=Sense Shield, 2=Van Kavach
  final logos = ['KAVACHVERSE', 'SENSE SHIELD', 'VAN KAVACH'];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(seconds: 8))..repeat();
    // Logos change every 2 sec - comes out & goes inside
    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 2));
      if (!mounted) return false;
      setState(() => logoIndex = (logoIndex + 1) % 3);
      return mounted;
    });
    Future.delayed(Duration(seconds: 6), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(height: 40),
          Text('Welcome To', style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Arial')),
          Text('KavachVerse V8.0 Ultimate', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, fontFamily: 'Arial')),
          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // India Flag Mandala - Continuous Rotation
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (_, child) => Transform.rotate(angle: _controller.value * 2 * math.pi, child: child),
                    child: Container(width: 260, height: 260, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.orange, width: 3), gradient: RadialGradient(colors: [Colors.orange, Colors.white, Colors.green]))),
                  ),
                  // Black & Gold Shield on top
                  Container(width: 140, height: 160, decoration: BoxDecoration(color: Colors.black, border: Border.all(color: Colors.amber, width: 4), borderRadius: BorderRadius.circular(20)), child: Icon(Icons.shield, size: 100, color: Colors.amber)),
                  // 3 Logos Behind - Comes Out & Goes Inside
                  Positioned(bottom: -10, child: AnimatedSwitcher(duration: Duration(milliseconds: 600), child: Text(logos[logoIndex], key: ValueKey(logos[logoIndex]), style: TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold)))),
                ],
              ),
            ),
          ),
          Text('Developer : © Satish Puthran', style: TextStyle(color: Colors.white, fontSize: 14, fontFamily: 'Arial')),
          Text('Logo Designed & Copyrighted By : © Munazza Khan', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12, fontFamily: 'Arial')),
          SizedBox(height: 4),
          Text('Made In 🇮🇳 With ❤️ Across The 🌍', style: TextStyle(color: Colors.white, fontSize: 14)),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
