import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

BigInt factorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

class FactorialPage extends StatefulWidget {
  @override
  State<FactorialPage> createState() => _FactorialPageState();
}

class _FactorialPageState extends State<FactorialPage> {
  String result = "";
  bool loading = false;

  void calculate() async {
    setState(() => loading = true);
    final output = await compute(factorial, 30000);
    setState(() {
      result = output.toString();
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Factorial Isolate")),
      body: Center(
        child: loading
            ? CircularProgressIndicator()
            : ElevatedButton(
          onPressed: calculate,
          child: Text("Calculate 30000!"),
        ),
      ),
    );
  }
}
