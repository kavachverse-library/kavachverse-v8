import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'splash.dart';
import 'siren.dart';
import 'compass_dart.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(KavachVerseApp());
}

class KavachVerseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KavachVerse V8.0 Ultimate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: Colors.black,
      ),
      home: SplashScreen(),
      routes: {
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}

// Gmail Login Screen - Black Box Owner
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Login with Gmail', style: TextStyle(color: Colors.white, fontSize: 22)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Gmail Login code here
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text('Continue with Gmail'),
            ),
            Text('Black Box will be locked to this Gmail', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// Home Screen - Siren + Compass Light
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('KavachVerse V8.0')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Siren Button - Hold 3 Sec
            GestureDetector(
              onLongPress: () {
                // Show Confirm -> startSiren()
              },
              child: Container(
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: Text('🚨 SIREN\nHOLD 3 SEC', textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // toggleTorch()
              },
              child: Text('🧭 Compass + Light'),
            ),
          ],
        ),
      ),
    );
  }
}
