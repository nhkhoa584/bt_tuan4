import 'package:flutter/material.dart';

class AsyncPage extends StatefulWidget {
  @override
  State<AsyncPage> createState() => _AsyncPageState();
}

class _AsyncPageState extends State<AsyncPage> {
  String text = "Loading user...";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    await Future.delayed(Duration(seconds: 3));
    setState(() {
      text = "User loaded successfully!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Async Task")),
      body: Center(child: Text(text, style: TextStyle(fontSize: 22))),
    );
  }
}
