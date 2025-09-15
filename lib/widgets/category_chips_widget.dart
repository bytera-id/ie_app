// lib/widgets/category_chips_widget.dart

import 'package:flutter/material.dart';
import '../screens/category_detail_page.dart'; // <-- Impor halaman baru kita

class CategoryChipsWidget extends StatelessWidget {
  const CategoryChipsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      'Wardrob\nset',
      'Kitchen\nset',
      'Walking\nset',
      'Custom dipan\n(Bedframe)',
      'Mater\nBedroom'
    ];

    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      children: categories.map((category) {
        // Hapus \n agar namanya kembali normal saat dikirim
        final categoryName = category.replaceAll('\n', ' ');

        return InkWell( // <-- TAMBAHKAN INI
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => CategoryDetailPage(
                  categoryName: categoryName,
                ),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  // Tentukan posisi awal dan akhir transisi
                  const begin = Offset(1.0, 0.0); // Mulai dari kanan (x=1.0)
                  const end = Offset.zero; // Selesai di posisi normal (x=0, y=0)
                  const curve = Curves.ease;

                  // Buat animasi
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  var offsetAnimation = animation.drive(tween);

                  // Gunakan widget SlideTransition
                  return SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  );
                },
              ),
            );
          },
          borderRadius: BorderRadius.circular(12.0), // Efek ripple mengikuti bentuk
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: const Color(0xFF4A3A2A),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 60),
              child: Text(
                category,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.2,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}