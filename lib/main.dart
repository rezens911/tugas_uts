import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Mahasiswa',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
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
  // (b) controller untuk input nama mahasiswa
  final TextEditingController _controller = TextEditingController();

  // (c) data mahasiswa disimpan dalam List<String>
  final List<String> _mahasiswa = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _tambahMahasiswa() {
    final nama = _controller.text.trim(); // (c) trim()

    if (nama.isNotEmpty) {
      setState(() {
        _mahasiswa.add(nama); // (c) tambah data
      });
      _controller.clear(); // (c) kosongkan kolom input
    }
  }

  @override
  Widget build(BuildContext context) {
    // (a) Scaffold + AppBar
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa'),
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white, 
      ),
      // (a) Column di dalam SafeArea
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // (b) input nama
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Nama Mahasiswa',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _tambahMahasiswa(),
              ),
              const SizedBox(height: 12),
              // (b) tombol Tambah
              ElevatedButton(
                onPressed: _tambahMahasiswa,
                child: const Text('Tambah'),
              ),
              const SizedBox(height: 16),
              // (c) ListView untuk menampilkan daftar mahasiswa
              Expanded(
                child: _mahasiswa.isEmpty
                    ? const Center(child: Text('Belum ada data mahasiswa'))
                    : ListView.builder(
                        itemCount: _mahasiswa.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text('${index + 1}'),
                              ),
                              title: Text(_mahasiswa[index]),
                            ),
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
