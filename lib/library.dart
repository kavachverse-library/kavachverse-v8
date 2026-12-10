// Library - Har Kitab Saath - IFLA / ISO 9001:2015 Format
import 'package:flutter/material.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final List<Map<String, String>> books = [];
  final titleCtrl = TextEditingController();
  final authorCtrl = TextEditingController();
  final tagCtrl = TextEditingController();

  void addBook() {
    if (titleCtrl.text.isEmpty) return;
    setState(() {
      books.add({
        'title': titleCtrl.text,
        'author': authorCtrl.text.isEmpty ? 'Unknown' : authorCtrl.text,
        'date': DateTime.now().toString().substring(0, 10),
        'location': 'KavachVerse',
        'tag': tagCtrl.text.isEmpty ? 'General' : tagCtrl.text,
        'owner': 'Gmail Owner', // Will be replaced with logged Gmail
      });
      titleCtrl.clear(); authorCtrl.clear(); tagCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Library - Har Kitab Saath'), backgroundColor: Colors.black),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(controller: titleCtrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(labelText: 'Book / Journal Title', labelStyle: TextStyle(color: Colors.grey))),
                TextField(controller: authorCtrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(labelText: 'Author', labelStyle: TextStyle(color: Colors.grey))),
                TextField(controller: tagCtrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(labelText: 'Tag - Safety / Forest / IAF / Health', labelStyle: TextStyle(color: Colors.grey))),
                SizedBox(height: 10),
                ElevatedButton(onPressed: addBook, child: Text('Add to Library - Never Deletes')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, i) {
                final b = books[i];
                return ListTile(
                  title: Text(b['title']!, style: TextStyle(color: Colors.white, fontFamily: 'Arial')),
                  subtitle: Text('${b['author']} | ${b['date']} | Tag: ${b['tag']} | Owner: ${b['owner']}', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  leading: Icon(Icons.book, color: Colors.amber),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Text('IFLA Rule: Title + Author + Date + Location + Tag + Owner. Preservation: No Auto-Delete.', style: TextStyle(color: Colors.grey, fontSize: 11), textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
