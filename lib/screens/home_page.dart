import 'package:flutter/material.dart';
import 'package:ie_app/screens/profile_page.dart';
import 'search_page.dart';
import 'favorite_page.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/bottom_nav_bar_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/category_chips_widget.dart';
import '../widgets/product_grid_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Daftar widget untuk setiap tab di BottomNavigationBar
  static const List<Widget> _pages = <Widget>[
    HomeContent(), // Konten untuk tab Home (index 0)
    SearchPage(),  // Konten untuk tab Search (index 1)
    FavoritePage(),// Konten untuk tab Favorite (index 2)
    ProfilePage(),  // Placeholder untuk tab Profile (index 3)
  ];

  // Fungsi yang dipanggil saat tab diganti
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tampilkan AppBar kustom hanya jika tab Home (index 0) yang aktif
      appBar: _selectedIndex == 0 ? const CustomAppBar() : null,

      // IndexedStack menampilkan halaman sesuai index yang aktif
      // dan menjaga state halaman lain agar tidak ter-reset
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // Komponen BottomNavigationBar yang sudah kita buat
      bottomNavigationBar: BottomNavBarWidget(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

// Widget terpisah untuk konten khusus tab Home agar kode lebih rapi
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SearchBarWidget(),
            const SizedBox(height: 20),
            const CategoryChipsWidget(),
            const SizedBox(height: 24),
            Text(
              'Mukin kamu juga suka',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const ProductGrid(),
          ],
        ),
      ),
    );
  }
}