// lib/main.dart — STATUS AKHIR HARI 1 (titik permulaan Hari 2)
import 'package:flutter/material.dart';
import 'theme.dart';
import 'models/programme.dart';
import 'screens/layout_playground_screen.dart';

void main() {
  runApp(const LabHari1App());
}

class LabHari1App extends StatelessWidget {
  const LabHari1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab Hari 1-2',
      debugShowCheckedModeBanner: false,
      theme: KptTheme.light, // gunakan tema KptTheme yang telah ditetapkan
      home: const LayoutPlaygroundScreen(), // Latihan 3
    );
  }
}

// ── ProgrammeInfoCard & SavedProgrammeCounter (Hari 1) ──────────
// ... (kekalkan kedua-dua class ini di bawah sekali fail, tidak
//      diubah hari ini — kita akan TUKAR body: di atas beberapa
//      kali sepanjang lab ini, tetapi class-class ini kekal wujud
//      sebagai rujukan/ujian).
// ── 1.1 — Ringkasan program TANPA Expanded (akan overflow) ──────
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
