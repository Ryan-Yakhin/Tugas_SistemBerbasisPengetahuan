import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final String label;
  final String imagePath;

  const MenuCard({
    super.key,
    required this.label,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        elevation: 4, // Efek bayangan
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20.0), // Jarak isi dari pinggir kartu
          child: SizedBox(
            height: 80,
            width: 40,
            child: Column(
              children: [
                Image.asset(
                  imagePath,
                  height: 40,
                  width: 40,
                  fit: BoxFit.contain,
            ),
                const SizedBox(height: 10), // Sedikit jarak antara icon dan teks
                Text(
                  label,
                  style: const TextStyle(
                      fontSize: 10, // Ukuran font agar lebih jelas
                      fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
