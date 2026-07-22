// lib/screens/programme_detail_screen.dart
import 'package:flutter/material.dart';

import '../models/programme.dart';
import 'application_form_screen.dart';
import '../models/application.dart';

class ProgrammeDetailScreen extends StatefulWidget {
  const ProgrammeDetailScreen({super.key, required this.programme});

  final Programme programme;

  @override
  State<ProgrammeDetailScreen> createState() => _ProgrammeDetailScreenState();
}

class _ProgrammeDetailScreenState extends State<ProgrammeDetailScreen> {
  bool _sudahMohon = false;

  Future<void> _mohon() async {
    final hasil = await Navigator.of(context).push<Application>(
      MaterialPageRoute(
        builder: (_) => ApplicationFormScreen(programme: widget.programme),
      ),
    );
    if (!mounted) return; // skrin mungkin sudah ditutup semasa menunggu
    if (hasil != null) {
      setState(() => _sudahMohon = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permohonan ${hasil.id} berjaya dihantar!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final programme = widget.programme;
    return Scaffold(
      appBar: AppBar(title: Text(programme.universityName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${programme.city}, ${programme.countryLabel}'),
            const SizedBox(height: 8),
            Text(programme.fieldOfStudy),
            const Spacer(),
            // ── 3.3 — Butang Mohon: buka borang, tunggu hasil (Application?) ──
            FilledButton.icon(
              onPressed: _sudahMohon ? null : _mohon,
              icon: Icon(_sudahMohon ? Icons.check : Icons.app_registration),
              label: Text(_sudahMohon ? 'Anda Telah Memohon' : 'Mohon'),
            ),
          ],
        ),
      ),
    );
  }
}
