// lib/widgets/programme_intake_tile.dart
// Latihan 4 — Card + ListTile: cara KEDUA memaparkan satu Programme,
// lebih padat berbanding ProgrammeBanner (Stack) dalam Latihan 2.

import 'package:flutter/material.dart';

import '../models/programme.dart';
import '../theme.dart';

/// Baris ringkas satu tawaran pengajian eTT.
///
/// Susun atur datang percuma daripada [ListTile] — tiada pengiraan jarak
/// manual seperti Stack/Positioned dalam ProgrammeBanner.
class ProgrammeIntakeTile extends StatelessWidget {
  const ProgrammeIntakeTile({super.key, required this.programme});

  final Programme programme;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.school_outlined, color: KptTheme.navy),
        title: Text(
          programme.universityName,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text('${programme.fieldOfStudy} · ${programme.intakeMonth}'),
        trailing: Text(
          '${programme.quotaSeats} tempat',
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
