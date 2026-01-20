import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../services/api_service.dart';

class DetailScreen extends StatefulWidget {
  final int nomorSurah;
  final String namaSurah;

  const DetailScreen({super.key, required this.nomorSurah, required this.namaSurah});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final AudioPlayer audioPlayer = AudioPlayer();
  String selectedQory = "01"; 

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.namaSurah)),
      body: FutureBuilder<Map<String, dynamic>>(
        future: ApiService().getDetailSurah(widget.nomorSurah),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else {
            var data = snapshot.data!;
            var ayatList = data['ayat'] as List;

            // FIX UTAMA: Menggunakan SingleChildScrollView agar seluruh halaman bisa di-scroll
            return SingleChildScrollView(
              child: Column(
                children: [
                  // Bagian Header & Pilihan Qory (Nilai Plus)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    color: Colors.green.shade50,
                    child: Column(
                      children: [
                        Text(data['namaLatin'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text("${data['tempatTurun']} • ${data['jumlahAyat']} Ayat"),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Pilih Qory:"),
                            // Dropdown yang bisa diklik
                            DropdownButton<String>(
                              value: selectedQory,
                              items: const [
                                DropdownMenuItem(value: "01", child: Text("Abdullah Al-Juhany")),
                                DropdownMenuItem(value: "02", child: Text("Abdul Muhsin Al-Qasim")),
                                DropdownMenuItem(value: "03", child: Text("Abdurrahman As-Sudais")),
                                DropdownMenuItem(value: "04", child: Text("Ibrahim Al-Dossari")),
                                DropdownMenuItem(value: "05", child: Text("Mishary Rashid Al-Afasy")),
                                DropdownMenuItem(value: "06", child: Text("Hani Ar-Rifai")),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedQory = value!;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
ElevatedButton.icon(
  icon: const Icon(Icons.play_arrow),
  label: const Text("Putar Murottal"),
  onPressed: () async {
    try {
	// Pastikan link audio tersedia
    String audioUrl = data['audioFull'][selectedQory]; 
    
    // Mengatur volume ke tingkat maksimal (1.0 adalah 100%)
    await audioPlayer.setVolume(10.0);
    
    // Hentikan suara lama sebelum memutar yang baru
    await audioPlayer.stop();
    
    	// Gunakan UrlSource secara eksplisit
    await audioPlayer.play(UrlSource(audioUrl));
    
	ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Memutar..."), duration: Duration(seconds: 2)),
    );
    } catch (e) {
    print("Error Audio: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Format audio tidak didukung browser ini.")),
      );
    }
  },
),
                      ],
                    ),
                  ),
                  // Daftar Ayat (Gambar 2)
                  ListView.builder(
                    shrinkWrap: true, // Agar tidak konflik dengan SingleChildScrollView
                    physics: const NeverScrollableScrollPhysics(), // Scroll dikendalikan SingleChildScrollView
                    itemCount: ayatList.length,
                    itemBuilder: (context, index) {
                      var ayat = ayatList[index];
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              ayat['teksArab'],
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 10),
                            Text(ayat['teksLatin'], style: const TextStyle(color: Colors.green, fontStyle: FontStyle.italic)),
                            const SizedBox(height: 5),
                            Text(ayat['teksIndonesia']),
                            const Divider(),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}