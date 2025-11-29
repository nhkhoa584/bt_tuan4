import 'package:flutter/material.dart';

// Import các file bài tập
import 'list_view_page.dart';
import 'grid_view_page.dart';
import 'shared_pref_page.dart';
import 'async_page.dart';
import 'factorial_isolate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab Week 4',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lab Week 4 Menu"),
      ),
      body: ListView(
        children: [
          _menuButton(
            context,
            "1. ListView Exercise",
            ListViewPage(),
          ),
          _menuButton(
            context,
            "2. GridView Exercise",
            GridViewPage(),
          ),
          _menuButton(
            context,
            "3. SharedPreferences Exercise",
            SharedPrefPage(),
          ),
          _menuButton(
            context,
            "4. Async Exercise",
            AsyncPage(),
          ),
          _menuButton(
            context,
            "5. Isolate Factorial",
            FactorialPage(),
          ),
        ],
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(fontSize: 20),
      ),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}
