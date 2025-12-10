import 'package:flutter/material.dart';

// Ganti import ini agar sesuai dengan lokasi file 'list_daftar_masakan.dart'
// Jika file tersebut ada di folder yang sama (lib/), cukup:
import 'list_daftar_masakan.dart';
// Atau gunakan package import lengkap seperti di HalamanUtama:
// import 'package:sistem_pakar_rekomendasi_menu_masakan_dengan_forward_chaining_menggunakan_flutter/list_daftar_masakan.dart';

class HalamanHasilRekomendasi extends StatelessWidget {
  final List<Makanan> hasilRekomendasi; // Data resep yang sudah difilter
  final String bahanDipilih;            // Nama bahan (misal: Ayam, Sapi)

  const HalamanHasilRekomendasi({
    super.key,
    required this.hasilRekomendasi,
    required this.bahanDipilih,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Olahan $bahanDipilih"),
        backgroundColor: Colors.orange, // Sesuaikan dengan tema HalamanUtama
      ),
      body: hasilRekomendasi.isEmpty
          ? Center(child: Text("Maaf, belum ada resep untuk $bahanDipilih"))
          : ListView.builder(
        itemCount: hasilRekomendasi.length,
        itemBuilder: (context, index) {
          final resep = hasilRekomendasi[index];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 60,
                  height: 60,
                  // Coba load gambar dari asset, jika gagal gunakan Icon
                  child: Image.asset(
                    resep.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.restaurant, color: Colors.orange),
                      );
                    },
                  ),
                ),
              ),
              title: Text(
                resep.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                // Perbaikan: Menggunakan properti .resep (bukan .desc)
                resep.resep,
                maxLines: 2,
                overflow: TextOverflow.ellipsis, // Titik-titik jika teks kepanjangan
              ),
              onTap: () {
                // Tampilkan Dialog Detail Resep saat diklik
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(resep.name),
                    content: SingleChildScrollView(
                      child: Text(resep.resep), // Tampilkan resep lengkap
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Tutup"),
                      )
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
