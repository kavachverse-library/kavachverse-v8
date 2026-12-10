// Splash Animation - KavachVerse V8.0 Ultimate
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // After 3 sec -> Go to Gmail Login
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your Logo Here
            Icon(Icons.shield, size: 120, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'KAVACHVERSE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                fontFamily: 'Arial',
              ),
            ),
            Text(
              'Har Yatra Surakshit, Har Kitab Saath',
              style: TextStyle(color: Colors.blue, fontSize: 16, fontFamily: 'Arial'),
            ),
          ],
        ),
      ),
    );
  }
}
