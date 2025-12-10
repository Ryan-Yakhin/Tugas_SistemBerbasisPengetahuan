import 'package:flutter/material.dart';

// IMPORT FILE KOMPONEN UI
import 'kartu.dart';
import 'kartu_pilih.dart';

// IMPORT HALAMAN HASIL
import 'masakan.dart';

// IMPORT DATA DAN MODEL
// Pastikan path ini sesuai dengan struktur folder project Anda
import 'package:sistem_pakar_rekomendasi_menu_masakan_dengan_forward_chaining_menggunakan_flutter/list_daftar_masakan.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // --- BAGIAN 1: VARIABEL PENYIMPANAN DATA ---

  // Variabel untuk menyimpan pilihan di setiap kategori (Single Selection)
  String? terpilihDaging;
  String? terpilihBumbu;

  // Getter untuk menggabungkan pilihan (untuk tampilan teks di tombol)
  List<String> get bahanTerpilih {
    List<String> gabungan = [];
    if (terpilihDaging != null) gabungan.add(terpilihDaging!);
    if (terpilihBumbu != null) gabungan.add(terpilihBumbu!);
    return gabungan;
  }

  // --- BAGIAN 2: LOGIKA PEMILIHAN ---

  // Fungsi untuk memilih item (Logika Toggle per Kategori)
  void pilihItem(String namaBahan, String kategori) {
    setState(() {
      if (kategori == 'Daging') {
        // Jika item yang sama diklik lagi, batalkan pilihan (deselect)
        if (terpilihDaging == namaBahan) {
          terpilihDaging = null;
        } else {
          terpilihDaging = namaBahan;
        }
      } else if (kategori == 'Bumbu') {
        if (terpilihBumbu == namaBahan) {
          terpilihBumbu = null;
        } else {
          terpilihBumbu = namaBahan;
        }
      }
    });
  }

  // --- BAGIAN 3: LOGIKA PROSES DATA (FORWARD CHAINING) ---

  // Fungsi Bantuan: Mengambil list menu dari satu bahan string
  List<String> _ambilMenuDariBahan(String bahan) {
    var data = dataBahanToMenu.firstWhere(
          (item) => item['name'].toString().toLowerCase() == bahan.toLowerCase(),
      orElse: () => {},
    );

    if (data.isEmpty) return [];

    String rawNames = data['food_name'];
    // "Ayam Kecap, Ayam Sambal" -> ["Ayam Kecap", "Ayam Sambal"]
    return rawNames.split(',').map((e) => e.trim()).toList();
  }

  void prosesPilihan() {
    // Validasi: Harus ada minimal 1 bahan
    if (terpilihDaging == null && terpilihBumbu == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pilih setidaknya satu bahan!")),
      );
      return;
    }

    List<String> menuKandidat = [];

    // --- LOGIKA FILTERING (AND / INTERSECTION) ---

    if (terpilihDaging != null && terpilihBumbu != null) {
      // KASUS 1: Pilih Daging DAN Bumbu (Cari Irisan)
      List<String> menuDaging = _ambilMenuDariBahan(terpilihDaging!);
      List<String> menuBumbu = _ambilMenuDariBahan(terpilihBumbu!);

      // Ambil menu yang ada di daftar daging DAN ada di daftar bumbu
      menuKandidat = menuDaging.where((element) => menuBumbu.contains(element)).toList();

    } else if (terpilihDaging != null) {
      // KASUS 2: Hanya pilih Daging
      menuKandidat = _ambilMenuDariBahan(terpilihDaging!);

    } else if (terpilihBumbu != null) {
      // KASUS 3: Hanya pilih Bumbu
      menuKandidat = _ambilMenuDariBahan(terpilihBumbu!);
    }

    // --- KONVERSI KE OBJEK MAKANAN ---

    List<Makanan> hasilAkhir = [];

    for (String namaMenu in menuKandidat) {
      // Cari detail resep
      var detail = dataDetailResep.firstWhere(
            (item) => item['name'].toString().toLowerCase() == namaMenu.toLowerCase(),
        orElse: () => {},
      );

      String isiResep = "Resep belum tersedia.";
      String gambar = "assets/masak.png"; // Default

      if (detail.isNotEmpty) {
        isiResep = detail['resep'];
        if (detail['imagePath'] != null) {
          gambar = detail['imagePath'];
        }
      } else {
        // Fallback gambar jika resep spesifik tidak punya gambar
        if (terpilihDaging != null) {
          var dataDaging = dataBahanToMenu.firstWhere((e) => e['name'] == terpilihDaging, orElse: () => {});
          if (dataDaging.isNotEmpty) gambar = dataDaging['imagePath'];
        }
      }

      hasilAkhir.add(Makanan(
        name: namaMenu,
        resep: isiResep,
        imagePath: gambar,
      ));
    }

    // Navigasi ke Halaman Hasil
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanHasilRekomendasi(
          hasilRekomendasi: hasilAkhir,
          bahanDipilih: bahanTerpilih.join(" + "),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        title: const Text('Pilih Bahan Dasar'),
        centerTitle: true,
      ),

      // Tombol Cari Resep
      floatingActionButton: bahanTerpilih.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: prosesPilihan,
        label: Text("Cari Resep (${bahanTerpilih.length})"),
        icon: const Icon(Icons.search),
        backgroundColor: Colors.orange,
      )
          : null,

      body: Padding(
        padding: const EdgeInsets.only(left: 10.0, bottom: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 20),

            // --- KATEGORI 1: DAGING ---
            _buildKategoriRow(
              judul: 'Daging',
              gambar: 'assets/dag.jpg', // Pastikan aset ini ada
              listPilihan: [
                _buildItem('Ayam', 'assets/ayam.png', 'Daging'),
                _buildItem('Sapi', 'assets/sapi.png', 'Daging'),
                _buildItem('Ikan', 'assets/ikan.png', 'Daging'),
              ],
            ),

            const SizedBox(height: 20),

            // --- KATEGORI 2: BUMBU ---
            _buildKategoriRow(
              judul: 'Bumbu',
              gambar: 'assets/bumbu.png', // Pastikan aset ini ada
              listPilihan: [
                _buildItem('Kecap', 'assets/kecap.png', 'Bumbu'), // Sesuaikan icon bumbu
                _buildItem('Sambal', 'assets/sambal.png', 'Bumbu'), // Sesuaikan icon bumbu
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget: Baris Kategori
  Widget _buildKategoriRow({
    required String judul,
    required String gambar,
    required List<Widget> listPilihan
  }) {
    return SizedBox(
      height: 150,
      child: Row(
        children: [
          // Widget MenuCard dari kartu.dart
          MenuCard(label: judul, imagePath: gambar),
          const SizedBox(width: 10),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: listPilihan,
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget: Item Pilihan
  Widget _buildItem(String label, String imagePath, String kategori) {
    // Tentukan status seleksi berdasarkan kategori
    bool isSelected = false;

    if (kategori == 'Daging') {
      isSelected = (terpilihDaging == label);
    } else if (kategori == 'Bumbu') {
      isSelected = (terpilihBumbu == label);
    }

    // Widget MenuCardTap dari kartu_pilih.dart
    return MenuCardTap(
      label: label,
      imagePath: imagePath,
      isSelected: isSelected,
      onTap: () => pilihItem(label, kategori),
    );
  }
}
