import 'package:flutter/material.dart';
import '../models/catatan.dart';
import '../services/api_service.dart';
import 'detail_page.dart';
import 'form_catatan_page.dart';
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  late Future<List<Catatan>> _futureCatatan;

  @override
  void initState() {
    super.initState();
    _loadCatatan();
  }

  void _loadCatatan() {
    _futureCatatan = ApiService.getCatatan();
  }

  Future<void> _refreshCatatan() async {
    setState(() {
      _loadCatatan();
    });

    await _futureCatatan;
  }

  Future<void> _bukaForm() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FormCatatanPage()),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        _loadCatatan();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan berhasil ditambahkan')),
      );
    }
  }

  Future<void> _bukaDetail(Catatan catatan) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailPage(id: catatan.id)),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        _loadCatatan();
      });
    }
  }

  Widget _buildDaftarCatatan() {
    return FutureBuilder<List<Catatan>>(
      future: _futureCatatan,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 60, color: Colors.red),
                  const SizedBox(height: 15),
                  const Text(
                    'Gagal mengambil data catatan',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Periksa koneksi internet atau server API.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadCatatan();
                      });
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          );
        }

        final catatan = snapshot.data ?? [];

        if (catatan.isEmpty) {
          return const Center(child: Text('Belum ada catatan'));
        }

        return RefreshIndicator(
          onRefresh: _refreshCatatan,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: catatan.length,
            itemBuilder: (context, index) {
              final item = catatan[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo.shade100,
                    child: const Icon(Icons.note_alt, color: Colors.indigo),
                  ),
                  title: Text(
                    item.judul,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        item.isi,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${item.tanggal} • ${item.kategori}',
                        style: const TextStyle(
                          color: Colors.indigo,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _bukaDetail(item),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DailyNote',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: _selectedIndex == 0 ? _buildDaftarCatatan() : const ProfilPage(),

      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: _bukaForm,
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            )
          : null,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.note_alt), label: 'Catatan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
