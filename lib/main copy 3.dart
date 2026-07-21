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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B5C), // navy — warna tema KptTheme
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ), // jarak LUAR kotak
            padding: const EdgeInsets.all(16), // jarak DALAM kotak
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '🇪🇬  Universiti Al-Azhar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A2B5C),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Kaherah (Cairo), Mesir',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 12),
                  Text('Bidang: Perubatan (Medicine)'),
                  SizedBox(height: 4),
                  Text('Anggaran yuran: RM23,000/tahun (ilustrasi)'),
                  SizedBox(height: 4),
                  Text('Kuota (ilustrasi): 40 tempat · Pengambilan: September'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
