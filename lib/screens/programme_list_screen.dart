// lib/screens/programme_list_screen.dart
// Latihan 5.1 — Tab "Program": senarai ringkas semua tawaran pengajian.
// Versi hari ini tanpa carian/tapisan (itu Hari 3–4).

import 'package:flutter/material.dart';

import '../data/sample_programmes.dart';
import '../widgets/programme_card.dart';
import '../screens/programme_detail_screen.dart';

class ProgrammeListScreen extends StatelessWidget {
  // const ProgrammeListScreen({super.key});
  const ProgrammeListScreen({super.key, this.countryFilter}); // 👈 UBAH

  /// null = semua negara; 'Egypt' / 'Morocco' = tapis negara itu sahaja.
  final String? countryFilter;

  @override
  Widget build(BuildContext context) {
    // 👇 TAMBAH — tapis senarai mengikut negara yang dipilih
    final items = countryFilter == null
        ? sampleProgrammes
        : sampleProgrammes.where((p) => p.country == countryFilter).toList();

    if (items.isEmpty) {
      return const Center(child: Text('Tiada tawaran untuk negara ini.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      // itemCount: sampleProgrammes.length,
      itemCount: items.length, // UBAH: items, bukan sampleProgrammes
      itemBuilder: (context, index) {
        // final p = sampleProgrammes[index];
        final p = items[index]; // UBAH
        return ProgrammeCard(
          programme: p,
          onTap: index == 0
              ? () => Navigator.of(context).pushNamed('/detail', arguments: p)
              : () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProgrammeDetailScreen(programme: p),
                  ),
                ),
        );
      },
    );
  }
}
