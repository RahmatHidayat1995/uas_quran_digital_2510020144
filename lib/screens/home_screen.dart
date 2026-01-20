import 'package:flutter/material.dart';
import '../models/surah_model.dart';
import '../services/api_service.dart';
import 'package:quran_application/screens/about_screen.dart';
import 'package:quran_application/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Surah"),
        backgroundColor: Colors.green, // Menambahkan warna hijau sesuai contoh
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Surah>>(
        future: ApiService().getAllSurah(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada data"));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final surah = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: Text("${surah.nomor}", style: const TextStyle(color: Colors.green)),
                    ),
                    title: Text(surah.namaLatin, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${surah.tempatTurun} • ${surah.jumlahAyat} Ayat"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey), // Tambahkan ikon panah sesuai gambar
                    onTap: () {
                      // FIX: Menambahkan navigasi ke Screen 2 (Detail)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            nomorSurah: surah.nomor,
                            namaSurah: surah.namaLatin,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}