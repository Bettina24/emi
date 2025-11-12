import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const EMIApp());

class EMIApp extends StatefulWidget {
  const EMIApp({super.key});
  @override
  State<EMIApp> createState() => _EMIAppState();
}

class _EMIAppState extends State<EMIApp> {
  final p = TextEditingController(); // loan amount
  final r = TextEditingController(); // interest rate
  final n = TextEditingController(); // months
  double emi = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("EMI Calculator")),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(controller: p, decoration: const InputDecoration(labelText: "Loan Amount")),
              TextField(controller: r, decoration: const InputDecoration(labelText: "Interest Rate %")),
              TextField(controller: n, decoration: const InputDecoration(labelText: "Months")),
              ElevatedButton(
                onPressed: () {
                  double P = double.parse(p.text);
                  double R = double.parse(r.text) / 12 / 100;
                  double N = double.parse(n.text);
                  setState(() {
                    emi = (P * R * pow(1 + R, N)) / (pow(1 + R, N) - 1);
                  });
                },
                child: const Text("Calculate EMI"),
              ),
              Text("Monthly EMI: ₹${emi.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18))
            ],
          ),
        ),
      ),
    );
  }
}
