// lib/screens/layout_playground_screen.dart
// Latihan 3 — Rangka Scaffold + AppBar, memaparkan semua 8 ProgrammeBanner
// dalam ListView yang boleh diskrol.

import 'package:flutter/material.dart';

import '../data/sample_programmes.dart';
import '../widgets/programme_banner.dart';
import '../widgets/programme_intake_tile.dart';

class LayoutPlaygroundScreen extends StatelessWidget {
  const LayoutPlaygroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Playground Layout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── 7.2 — Tajuk guna tema global, BUKAN TextStyle sebaris ──
          Text(
            'Semua Tawaran Pengajian',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),

          // ── 3.2 — Satu ProgrammeBanner bagi setiap program ──
          for (final p in sampleProgrammes)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ProgrammeBanner(programme: p),
            ),

          // ── 4.3 — Cara KEDUA paparkan data sama: Card + ListTile ──
          const SizedBox(height: 8),
          Text(
            'Versi Ringkas (Card + ListTile)',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final p in sampleProgrammes) ProgrammeIntakeTile(programme: p),
        ],
      ),
    );
  }
}
