class Surah {
  final int nomor;
  final String namaLatin;
  final String nama;
  final int jumlahAyat;
  final String tempatTurun;

  Surah({required this.nomor, required this.namaLatin, required this.nama, 
        required this.jumlahAyat, required this.tempatTurun});

  // Fungsi untuk mengubah JSON dari API menjadi objek Surah
  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      nomor: json['nomor'],
      namaLatin: json['namaLatin'],
      nama: json['nama'],
      jumlahAyat: json['jumlahAyat'],
      tempatTurun: json['tempatTurun'],
    );
  }
}