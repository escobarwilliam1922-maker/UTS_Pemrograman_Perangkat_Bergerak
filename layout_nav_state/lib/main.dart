import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanNavLayoutApp());
}

class LatihanNavLayoutApp extends StatelessWidget {
  const LatihanNavLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout, Navigasi & State',
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanUtama(),
        '/kedua': (context) => const HalamanKedua(),
      },
    );
  }
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _jumlahKlik = 0;
  final List<String> _itemMateri = [
    'MaterialApp & Theme',
    'Scaffold & AppBar',
    'SafeArea, Column & Expanded',
    'ListView Responsif',
    'Navigator.pushNamed vs pushReplacementNamed',
    'setState() vs Provider',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tata Letak & Navigasi')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('State lokal (setState): $_jumlahKlik'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => setState(() => _jumlahKlik++),
                child: const Text('Update State Lokal'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/kedua'),
                child: const Text('Buka Halaman Kedua (pushNamed)'),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: _itemMateri.length,
                  itemBuilder: (context, index) => ListTile(
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(_itemMateri[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HalamanKedua extends StatelessWidget {
  const HalamanKedua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Kedua')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
          child: const Text('Ganti Halaman ke Utama (pushReplacementNamed)'),
        ),
      ),
    );
  }
}