import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefPage extends StatefulWidget {
  @override
  State<SharedPrefPage> createState() => _SharedPrefPageState();
}

class _SharedPrefPageState extends State<SharedPrefPage> {
  final TextEditingController nameController = TextEditingController();
  String savedName = "No data";

  Future<void> saveName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", nameController.text);
  }

  Future<void> showName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedName = prefs.getString("username") ?? "No data";
    });
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shared Preferences")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                label: Text("Enter name"),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(onPressed: saveName, child: Text("Save Name")),
            ElevatedButton(onPressed: showName, child: Text("Show Name")),
            ElevatedButton(
              onPressed: clearData,
              child: Text("Clear"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),

            SizedBox(height: 20),
            Text("Saved name: $savedName",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
