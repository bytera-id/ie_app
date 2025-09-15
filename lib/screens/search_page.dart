// lib/screens/search_page.dart

import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import '../widgets/product_card_widget.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _allProducts = [
    {'images': ['assets/images/kitchenset1.png', 'assets/images/kitchenset2.png'], 'category': 'Kitchen set', 'title': 'Modern klasik Mater Ba...', 'description': '...', 'likes': 52},
    {'images': ['assets/images/kasur1.png', 'assets/images/kasur2.png'], 'category': 'Mater Bedroom', 'title': 'Modern klasik Mater Ba...', 'description': '...', 'likes': 12},
  ];
  List<Map<String, dynamic>> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _filteredProducts = _allProducts;
    _searchController.text = "Moderen Klasik";
    _filterProducts();
  }

  void _filterProducts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final title = (product['title'] as String).toLowerCase();
        final category = (product['category'] as String).toLowerCase();
        return title.contains(query) || category.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => _filterProducts(),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0), borderSide: BorderSide.none),
                  hintText: 'Cari produk...',
                  prefixIcon: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFFE57905)), onPressed: () {}),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Container(
                      decoration: const BoxDecoration(color: Color(0xFF4A3A2A), shape: BoxShape.circle),
                      child: IconButton(icon: const Icon(Icons.search, color: Color(0xFFE57905)), onPressed: _filterProducts),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
                child: GridView.builder(
                  itemCount: _filteredProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16.0, mainAxisSpacing: 16.0, childAspectRatio: 0.7),
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return ProductCard(
                      imageUrl: (product['images'] as List<String>)[0],
                      category: product['category'] as String,
                      title: product['title'] as String,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) => ProductDetailPage(product: product),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0); // Mulai dari kanan
                              const end = Offset.zero;       // Selesai di tengah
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
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}