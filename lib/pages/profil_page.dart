import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 30),

          const CircleAvatar(
            radius: 55,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, size: 65, color: Colors.white),
          ),

          const SizedBox(height: 20),

          const Text(
            'Profil Mahasiswa',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 25),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Nama'),
                  subtitle: const Text('Muhammad Azra Pratama'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.badge),
                  title: const Text('NIM'),
                  subtitle: const Text('707012400045'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.school),
                  title: const Text('Kelas'),
                  subtitle: const Text('D4 SIKC 48-05'),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.phone_android),
                  title: Text('Program Studi'),
                  subtitle: Text('Sistem Informasi Kota Cerdas'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
