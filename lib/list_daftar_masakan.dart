import 'package:flutter/material.dart';

// 1. MODEL CLASS
class Makanan {
  final String name;
  final String resep;
  final String imagePath;

  Makanan({
    required this.name,
    required this.resep,
    required this.imagePath,
  });
}

// 2. DATA TAHAP 1: PEMETAAN BAHAN -> NAMA MENU
// Kunci 'name' di sini harus cocok dengan teks tombol di HalamanUtama (Ayam, Sapi, Kecap, dll)
List<Map<String, dynamic>> dataBahanToMenu = [
  // --- KATEGORI DAGING ---
  {
    "name": "Ayam",
    "food_name": "Ayam Kecap, Ayam Sambal", // Jika pilih Ayam, muncul menu ini
    "imagePath": "assets/ayam.png",
  },
  {
    "name": "Sapi",
    "food_name": "Sapi Kecap, Sapi Sambal",
    "imagePath": "assets/sapi.png",
  },
  {
    "name": "Ikan",
    "food_name": "Ikan Kecap, Ikan Sambal",
    "imagePath": "assets/ikan.png",
  },

  // --- KATEGORI BUMBU ---
  {
    "name": "Kecap",
    "food_name": "Ayam Kecap, Sapi Kecap, Ikan Kecap", // Jika pilih Kecap, muncul menu ini
    "imagePath": "assets/ayam.png", // Icon dummy
  },
  {
    "name": "Sambal",
    "food_name": "Ayam Sambal, Sapi Sambal, Ikan Sambal",
    "imagePath": "assets/sapi.png", // Icon dummy
  },
];

// 3. DATA TAHAP 2: DETAIL RESEP
// 'name' di sini harus persis sama dengan salah satu item di 'food_name' di atas
List<Map<String, dynamic>> dataDetailResep = [
  // --- OLAHAN AYAM ---
  {
    "name": "Ayam Kecap",
    "resep": "Bahan:\n- 500g Ayam potong\n- Bawang Putih & Merah\n- Kecap Manis\n\nCara Masak:\n1. Goreng ayam setengah matang.\n2. Tumis bawang hingga harum.\n3. Masukkan ayam, tambahkan kecap dan air.\n4. Masak hingga kuah mengental.",
    "imagePath": "assets/yamkecap.png",
  },
  {
    "name": "Ayam Sambal",
    "resep": "Bahan:\n- 500g Ayam\n- Cabai Merah & Rawit\n\nCara Masak:\n1. Ungkep ayam lalu goreng kering.\n2. Ulek kasar cabai dan bawang.\n3. Tumis sambal hingga matang berminyak.\n4. Penyet ayam di atas sambal.",
    "imagePath": "assets/ayam.png",
  },

  // --- OLAHAN SAPI ---
  {
    "name": "Sapi Kecap",
    "resep": "Bahan:\n- Daging Sapi Iris\n- Kecap Manis\n- Lada Hitam\n\nCara Masak:\n1. Marinasi sapi dengan saus tiram.\n2. Tumis bawang bombay.\n3. Masukkan sapi, masak cepat api besar.\n4. Tuang kecap manis, aduk rata.",
    "imagePath": "assets/sapi.png",
  },
  {
    "name": "Sapi Sambal",
    "resep": "Bahan:\n- Daging Sapi (Empal)\n- Sambal Balado\n\nCara Masak:\n1. Rebus daging dengan rempah hingga empuk.\n2. Gepuk daging lalu goreng sebentar.\n3. Tumis bumbu balado, masukkan daging.",
    "imagePath": "assets/sapi.png",
  },

  // --- OLAHAN IKAN ---
  {
    "name": "Ikan Kecap",
    "resep": "Bahan:\n- Ikan Mas/Nila\n- Kecap Manis\n- Jahe\n\nCara Masak:\n1. Goreng ikan hingga matang.\n2. Tumis irisan jahe dan bawang.\n3. Beri air dan kecap, biarkan mendidih.\n4. Siram kuah ke atas ikan goreng.",
    "imagePath": "assets/ikan.png",
  },
  {
    "name": "Ikan Sambal",
    "resep": "Bahan:\n- Ikan Laut\n- Sambal Dabu-dabu\n\nCara Masak:\n1. Bakar atau goreng ikan.\n2. Potong dadu tomat, cabai, bawang merah.\n3. Beri perasan jeruk nipis dan minyak panas.\n4. Siram di atas ikan.",
    "imagePath": "assets/ikan.png",
  },
];
