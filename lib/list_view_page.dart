import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {"name": "Pham Phu Dung", "phone": "0123 456 789"},
    {"name": "Dinh Quang Bach", "phone": "0987 654 321"},
    {"name": "Le Dinh Tam", "phone": "0555 333 222"},
    {"name": "Nguyen Thanh Nhan", "phone": "0111 222 333"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact List")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final user = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(user["name"]!),
            subtitle: Text(user["phone"]!),
          );
        },
      ),
    );
  }
}
