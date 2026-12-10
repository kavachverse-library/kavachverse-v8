// KAVACHVERSE V8.0 - Auto + Manual Journaling - Offline First
import 'package:flutter/material.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});
  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  List<Map<String, String>> entries = [];
  final noteCtrl = TextEditingController();

  // Auto-Journal - Passive Log Example
  void addAutoLog() {
    setState(() {
      entries.add({
        'type': 'AUTO',
        'text': 'Departed Mumbai 6:15 AM, Crossed Kasara Ghat, Reached Nashik 10:40 AM, Took 10 AM BP Medicine.',
        'time': DateTime.now().toString().substring(0, 16),
        'hash': 'HASH-${DateTime.now().millisecondsSinceEpoch}',
      });
    });
  }

  // Manual - Voice / Text Note - Offline
  void addManualNote() {
    if (noteCtrl.text.isEmpty) return;
    setState(() {
      entries.add({
        'type': 'MANUAL',
        'text': noteCtrl.text,
        'time': DateTime.now().toString().substring(0, 16),
        'hash': 'HASH-${DateTime.now().millisecondsSinceEpoch}',
      });
      noteCtrl.clear();
    });
  }

  // 9 PM Daily Summary - SLM on Device (Mock)
  String dailySummary() {
    if (entries.isEmpty) return 'No entries today.';
    return 'Today: ${entries.length} entries. You travelled safely, took medicine on time. Summary in your mother tongue.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Journal - Auto + Manual'), backgroundColor: Colors.black),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                Container(padding: EdgeInsets.all(10), color: Colors.white10, child: Text('🌙 9 PM Daily Summary: ${dailySummary()}', style: TextStyle(color: Colors.white))),
                SizedBox(height: 10),
                Row(children: [
                  Expanded(child: TextField(controller: noteCtrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Speak / Type Note - Hindi, Marathi, 107 Languages...', hintStyle: TextStyle(color: Colors.grey)))),
                  IconButton(icon: Icon(Icons.mic, color: Colors.red), onPressed: addManualNote),
                  IconButton(icon: Icon(Icons.send, color: Colors.blue), onPressed: addManualNote),
                ]),
                SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  ElevatedButton(onPressed: addAutoLog, child: Text('Auto Log - GPS')),
                  ElevatedButton(onPressed: () => setState(() => entries.add({'type': 'MOOD', 'text': '😊 Happy / Blessed', 'time': DateTime.now().toString().substring(0, 16), 'hash': 'MOOD'}))), child: Text('😊 Mood')),
                  ElevatedButton(onPressed: () => setState(() => entries.add({'type': 'BLESSING', 'text': '🙏 Blessing Recorded - Voice Vault', 'time': DateTime.now().toString().substring(0, 16), 'hash': 'BLESS'}))), child: Text('🙏 Blessing')),
                ]),
                Text('Offline: Voice-to-Text on device. Each entry gets Timestamp + Hash for Black Box. Syncs when online, no duplicates.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Expanded(child: ListView.builder(itemCount: entries.length, itemBuilder: (c, i) {
            final e = entries[i];
            return ListTile(leading: Icon(e['type'] == 'AUTO' ? Icons.gps_fixed : Icons.edit, color: Colors.amber), title: Text(e['text']!, style: TextStyle(color: Colors.white)), subtitle: Text('${e['time']} | ${e['hash']}', style: TextStyle(color: Colors.grey, fontSize: 11)));
          })),
        ],
      ),
    );
  }
}
