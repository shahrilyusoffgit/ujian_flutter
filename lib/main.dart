// lib/main.dart — STATUS AKHIR HARI 2
import 'package:flutter/material.dart';

import 'models/programme.dart';
//  import 'screens/home_screen.dart';
import 'theme.dart';
import '../screens/programme_detail_screen.dart';
import 'widgets/lifecycle_demo.dart';
import 'screens/lab_hari4_screen.dart';

void main() {
  runApp(const EttMobileApp());
}

class EttMobileApp extends StatelessWidget {
  const EttMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eTT Mobile',
      debugShowCheckedModeBanner: false,
      theme: KptTheme.light, // tema navy + emas
      // home: const HomeScreen(), // skrin kekal aplikasi
      home: const LabHari4Screen(), // skrin kekal aplikasi
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final programme = settings.arguments as Programme;
          return MaterialPageRoute(
            builder: (_) => ProgrammeDetailScreen(programme: programme),
          );
        }
        // Latihan 6 — laluan ujian untuk demo kitaran hayat
        if (settings.name == '/lifecycle') {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(title: const Text('Demo Kitaran Hayat')),
              body: const Center(child: LifecycleDemo()),
            ),
          );
        }
        return null; // laluan tidak dikenali
      },
    );
  }
}

// ── Rujukan Hari 1 + Latihan 1 ──────────────────────────────────
// Kelas di bawah tidak lagi dipaparkan (HomeScreen menggantikan
// home:), tetapi dikekalkan sebagai rujukan latihan terdahulu.

// ── 1.3 — Ringkasan program DENGAN Expanded (overflow selesai) ──
class ProgrammeSummaryRow extends StatelessWidget {
  const ProgrammeSummaryRow({super.key, required this.programme});

  final Programme programme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              programme.universityName,
              style: const TextStyle(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(' — ${programme.city}, ${programme.countryLabel}'),
        ],
      ),
    );
  }
}
