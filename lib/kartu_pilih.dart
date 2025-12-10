import 'package:flutter/material.dart';

class MenuCardTap extends StatelessWidget { // Ubah jadi Stateless
  final String label;
  final String imagePath;
  final bool isSelected; // Menerima status dari parent
  final VoidCallback onTap; // Callback saat diklik

  const MenuCardTap({
    super.key,
    required this.label,
    required this.imagePath,
    required this.isSelected, // Wajib diisi
    required this.onTap,      // Wajib diisi
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            // Border hijau jika isSelected true
            side: isSelected
                ? const BorderSide(color: Colors.green, width: 2)
                : BorderSide.none,
          ),
          // Background hijau muda jika isSelected true
          color: isSelected ? Colors.green.withOpacity(0.1) : null,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              height: 80,
              width: 80,
              child: Column(
                children: [
                  Image.asset(
                    imagePath,
                    height: 40,
                    width: 40,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      // Warna teks hijau jika dipilih
                      color: isSelected ? Colors.green : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
