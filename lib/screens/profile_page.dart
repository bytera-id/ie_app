import 'package:flutter/material.dart';
import 'project_page.dart';
import '../widgets/profile_menu_item.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Helper widget untuk membuat judul seksi (ACCOUNT, ABOUT)
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 24, 8, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            // Aksi kembali, bisa dihubungkan ke navigasi tab home
          },
        ),
        title: const Text(
          'PROFILE',
          style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black54, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // -- HEADER PROFIL --
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/profile.jpg'), // Pastikan gambar ini ada di assets
              ),
              const SizedBox(height: 12),
              const Text(
                'DIANA SAPUTRI',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                'dianasaputri18@gmail.com',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 20),

              // -- SEKSI ACCOUNT --
              _buildSectionTitle('ACCOUNT'),
              ProfileMenuItem(icon: Icons.person_outline, title: 'Edit Profile', onTap: () {}),
              ProfileMenuItem(
                icon: Icons.list_alt_outlined,
                title: 'Project Kamu',
                onTap: () {
                  // Navigasi ke halaman Project dengan transisi geser
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) => const ProjectPage(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0);
                        const end = Offset.zero;
                        const curve = Curves.ease;
                        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                        return SlideTransition(
                          position: animation.drive(tween),
                          child: child,
                        );
                      },
                    ),
                  );
                },
              ),

              // -- SEKSI ABOUT --
              _buildSectionTitle('ABOUT'),
              ProfileMenuItem(icon: Icons.shield_outlined, title: 'Terms and Conditions', onTap: () {}),
              ProfileMenuItem(icon: Icons.privacy_tip_outlined, title: 'Privacy Policy', onTap: () {}),

              const SizedBox(height: 30),

              // -- TOMBOL SIGN OUT --
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: Color(0xFFE57905)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'SIGN OUT',
                    style: TextStyle(
                      color: Color(0xFFE57905),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}