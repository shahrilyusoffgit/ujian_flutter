import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('eTT Mobile')),
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Stack(
            children: [
              // Widget pertama = lapisan paling bawah
              Container(height: 160, color: Colors.red),
              // Widget seterusnya ditindan di ATAS lapisan sebelumnya
              Positioned(top: 12, right: 12, child: Container(/* pill */)),
            ],
          ),
        ),
      ),
    );
  }
}
