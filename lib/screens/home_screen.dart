// lib/screens/home_screen.dart
// Latihan 5 — Skrin KEKAL aplikasi: 3 tab (BottomNavigationBar) + Drawer negara.

import 'package:flutter/material.dart';

import '../theme.dart';
import 'my_applications_screen.dart';
import 'profile_screen.dart';
import 'programme_list_screen.dart';
// import 'package:ujian_flutter/screens/home_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  /// Label BM untuk negara yang sedang ditapis (null jika semua). //shah
  String? get _filterLabel => switch (_countryFilter) {
    'Egypt' => 'Mesir',
    'Morocco' => 'Maghribi',
    _ => null,
  };

  /// Negara dipilih dalam Drawer. null = semua negara.
  String? _countryFilter; // TAMBAH

  static const _titles = ['Program', 'Permohonan Saya', 'Profil']; //shah
  // static const _screens = [
  //   ProgrammeListScreen(),
  //   MyApplicationsScreen(),
  //   ProfileScreen(),
  // ];

  void _selectCountry(String? country) {
    // Buat masa ini: tutup Drawer sahaja. Tapisan sebenar memerlukan
    // setState() + hantar data ke widget anak — itu Hari 3 (SESI 5).
    setState(() => _countryFilter = country); // UBAH — inilah kuncinya
    Navigator.of(context).pop(); // tutup Drawer
  }

  @override
  Widget build(BuildContext context) {
    // 👇 TAMBAH — dibina dalam build() supaya _countryFilter terkini sampai
    final screens = [
      ProgrammeListScreen(countryFilter: _countryFilter),
      const MyApplicationsScreen(),
      const ProfileScreen(),
    ];

    // Tunjuk negara yang ditapis pada tajuk, contoh: "Program · Mesir".
    final title = _index == 0 && _filterLabel != null
        ? '${_titles[_index]} · $_filterLabel'
        : _titles[_index];

    return Scaffold(
      // appBar: AppBar(title: Text('eTT Mobile · ${_titles[_index]}')),
      appBar: AppBar(title: Text('eTT Mobile · $title')), // UBAH
      drawer: _CountryDrawer(
        selected: _countryFilter, // TAMBAH
        onSelect: _selectCountry,
      ),
      // body: _screens[_index],
      body: screens[_index], // UBAH: screens, bukan _screens
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: KptTheme.navy,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: 'Program',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            label: 'Permohonan Saya',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _CountryOption {
  const _CountryOption(this.value, this.label, this.flag);
  final String? value;
  final String label;
  final String flag;
}

class _CountryDrawer extends StatelessWidget {
  const _CountryDrawer({
    required this.selected,
    required this.onSelect,
  }); // UBAH
  final String? selected; // TAMBAH
  // const _CountryDrawer({required this.onSelect});
  final void Function(String?) onSelect;

  static const _options = [
    _CountryOption(null, 'Semua Negara', '🌍'),
    _CountryOption('Egypt', 'Mesir', '🇪🇬'),
    _CountryOption('Morocco', 'Maghribi', '🇲🇦'),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: KptTheme.navy),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'eTT Mobile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Program pengajian Timur Tengah',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          for (final option in _options)
            ListTile(
              leading: Text(option.flag, style: const TextStyle(fontSize: 22)),
              title: Text(option.label),
              selected: option.value == selected, // TAMBAH — tanda pilihan
              selectedColor: KptTheme.navy, // TAMBAH
              onTap: () => onSelect(option.value),
            ),
          // ── Hari 3, Latihan 6 — pintu masuk demo kitaran hayat ──
          const Divider(),
          ListTile(
            leading: const Icon(Icons.science_outlined, color: KptTheme.navy),
            title: const Text('Demo Kitaran Hayat'),
            subtitle: const Text('Lihat log initState / build / dispose'),
            onTap: () {
              Navigator.of(context).pop(); // tutup Drawer dahulu
              Navigator.of(context).pushNamed('/lifecycle');
            },
          ),
        ],
      ),
    );
  }
}
