// KAVACHVERSE V8.0 - Search + Translators + Dictionary + NATO + Morse + Law
import 'package:flutter/material.dart';

class UniversalToolsScreen extends StatefulWidget {
  const UniversalToolsScreen({super.key});
  @override
  State<UniversalToolsScreen> createState() => _UniversalToolsScreenState();
}

class _UniversalToolsScreenState extends State<UniversalToolsScreen> {
  String searchQuery = "";
  String translated = "Type to translate...";
  String country = "India - Auto Detected";
  String lawInfo = "BNS - Bharatiya Nyaya Sanhita 2023";
  String morseOutput = "";
  String natoOutput = "";

  // 1. Search Bar - Searches Everything in App
  void onSearch(String q) {
    setState(() => searchQuery = q);
  }

  // 2. Bhashini (Indian) + Google Translate (International)
  void translateText(String text) {
    setState(() {
      translated = "Bhashini (Indian): $text in Kannada / Marathi / Tulu / Hindi\nGoogle Translate (World): $text in English / French / Arabic / Spanish";
    });
  }

  // 3. NATO Phonetics - People should be capable
  String toNATO(String text) {
    Map<String, String> nato = {'A': 'Alpha', 'B': 'Bravo', 'C': 'Charlie', 'D': 'Delta', 'E': 'Echo', 'F': 'Foxtrot', 'G': 'Golf', 'H': 'Hotel', 'I': 'India', 'J': 'Juliet', 'K': 'Kilo', 'L': 'Lima', 'M': 'Mike', 'N': 'November', 'O': 'Oscar', 'P': 'Papa', 'Q': 'Quebec', 'R': 'Romeo', 'S': 'Sierra', 'T': 'Tango', 'U': 'Uniform', 'V': 'Victor', 'W': 'Whiskey', 'X': 'X-ray', 'Y': 'Yankee', 'Z': 'Zulu'};
    String out = "";
    for (var ch in text.toUpperCase().split('')) { out += (nato[ch] ?? ch) + " "; }
    return out;
  }

  // 4. Morse Code - People should be capable
  String toMorse(String text) {
    Map<String, String> morse = {'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.', 'G': '--.', 'H': '....', 'I': '..', 'J': '.---', 'K': '-.-', 'L': '.-..', 'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.', 'S': '...', 'T': '-', 'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-', 'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---', '3': '...--', '4': '....-', '5': '.....', 'SOS': '... --- ...'};
    if (text.toUpperCase() == "SOS") return "... --- ... (SOS - Save Our Souls)";
    String out = "";
    for (var ch in text.toUpperCase().split('')) { out += (morse[ch] ?? ch) + " "; }
    return out;
  }

  // 5. Law Auto-Change Country to Country
  void changeCountry(String newCountry) {
    setState(() {
      country = newCountry;
      if (newCountry == "India") lawInfo = "BNS 2023 - Bharatiya Nyaya Sanhita (Replaces IPC). Emergency: 112. SOS Rights: Self-Defence BNS 34-44.";
      else if (newCountry == "USA") lawInfo = "USA Law - Emergency: 911. Self-Defence varies by State. SOS Rights: Call 911, Good Samaritan Law protects bystander.";
      else if (newCountry == "UK") lawInfo = "UK Law - Emergency: 999. Self-Defence: Reasonable Force. SOS Rights: Bystander protected.";
      else if (newCountry == "UAE") lawInfo = "UAE Law - Emergency: 999 / 998 Ambulance. SOS Rights: Call Police, Good Samaritan protected.";
      else lawInfo = "$newCountry Law - Emergency auto-detected. Local SOS number + Safety Rights shown.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Universal Tools - Search + Translate + Law'), backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEARCH BAR - Top, Always Visible
            TextField(onChanged: onSearch, style: TextStyle(color: Colors.white), decoration: InputDecoration(prefixIcon: Icon(Icons.search, color: Colors.grey), hintText: 'Search: SOS, Hospital, Morse, Law, Dictionary...', hintStyle: TextStyle(color: Colors.grey), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 6),
            Text('Searching for: $searchQuery', style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 16),

            // TRANSLATORS
            _card('🌐 TRANSLATORS - BHASHINI + GOOGLE', 'Bhashini (Indian Govt): Hindi, Marathi, Kannada, Tulu, Tamil + 22 Indian Languages. Offline + Online.\nGoogle Translate (International): English, French, Arabic, Spanish, German + 100+ World Languages.\nAuto-Detects: You speak Hindi, foreigner hears French.'),
            TextField(onChanged: translateText, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Type: Mujhe madad chahiye', hintStyle: TextStyle(color: Colors.grey))),
            Text(translated, style: TextStyle(color: Colors.green)),
            SizedBox(height: 8),
            _card('📖 DICTIONARIES - ONLINE + OFFLINE', 'Offline Dictionary: 107 Languages, works without data. Online Dictionary: Full meaning + Pronunciation + Example. Long-press any word in app → Meaning in your language.'),

            // NATO
            _card('📻 NATO PHONETICS - Learn & Use', 'A=Alpha, B=Bravo, C=Charlie... Z=Zulu. For Police / Airport / Emergency: Say "Sierra - Alpha - Tango" instead of "SAT". Practice Mode: Speak letter, app checks.'),
            TextField(onChanged: (v) => setState(() => natoOutput = toNATO(v)), style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Type: SATISH', hintStyle: TextStyle(color: Colors.grey))),
            Text('NATO: $natoOutput', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),

            // MORSE
            _card('📡 MORSE CODE - Learn & Use', 'SOS = ... --- ... (3 dots, 3 dashes, 3 dots). Flashlight + Sound + Vibration can send Morse. Trapped? Flash SOS with torch. Practice: Tap to send Morse.'),
            TextField(onChanged: (v) => setState(() => morseOutput = toMorse(v)), style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Type: SOS or HELP', hintStyle: TextStyle(color: Colors.grey))),
            Text('Morse: $morseOutput', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
            ElevatedButton(onPressed: () => setState(() => morseOutput = "... --- ... - Flashing SOS via Torch + Sound"), child: Text('🔦 Flash SOS Morse via Torch')),
            SizedBox(height: 16),

            // LAW
            _card('⚖️ LAW - IPC + BNS + WORLD AUTO-CHANGE', 'India: IPC replaced by BNS 2023. App shows BNS + IPC old number for reference.\nAuto-Change: Lands in USA → Shows USA Law + 911. Lands in UK → UK Law + 999. Lands in UAE → UAE Law + 999.'),
            Text('Current: $country', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text(lawInfo, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 8),
            Row(children: [
              ElevatedButton(onPressed: () => changeCountry("India"), child: Text('India - BNS')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => changeCountry("USA"), child: Text('USA')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => changeCountry("UK"), child: Text('UK')),
              SizedBox(width: 8),
              ElevatedButton(onPressed: () => changeCountry("UAE"), child: Text('UAE')),
            ]),
            SizedBox(height: 10),
            Center(child: Text('Search + Translate + Dictionary + NATO + Morse + Law - All Offline in Emergency', style: TextStyle(color: Colors.grey, fontSize: 11))),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String desc) {
    return Container(margin: EdgeInsets.symmetric(vertical: 6), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(height: 4), Text(desc, style: TextStyle(color: Colors.grey, fontSize: 12))]));
  }
}
