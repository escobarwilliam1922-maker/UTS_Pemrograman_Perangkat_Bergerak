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
      title: 'Daftar Mahasiswa',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _namaController = TextEditingController();
  final List<String> _daftarMahasiswa = [];

  void _tambahMahasiswa() {
    final String nama = _namaController.text.trim();
    if (nama.isNotEmpty) {
      setState(() {
        _daftarMahasiswa.add(nama);
      });
      _namaController.clear();
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mahasiswa',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _tambahMahasiswa,
                child: const Text('Tambah'),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _daftarMahasiswa.isEmpty
                    ? const Center(child: Text('Belum ada data mahasiswa'))
                    : ListView.builder(
                        itemCount: _daftarMahasiswa.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: Text('${index + 1}.'),
                            title: Text(_daftarMahasiswa[index]),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}