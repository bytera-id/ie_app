import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      // Logo ditempatkan di 'leading' (sisi kiri)
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Image.asset('assets/images/ic_launcher.png', width: 40),
      ),
      // Ikon notifikasi ditempatkan di 'actions' (sisi kanan)
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black54, size: 28),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); // Menentukan tinggi standar AppBar
}