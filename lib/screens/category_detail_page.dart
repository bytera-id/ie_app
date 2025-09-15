// lib/screens/category_detail_page.dart

import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/bottom_nav_bar_widget.dart';

class CategoryDetailPage extends StatefulWidget {
  final String categoryName;
  const CategoryDetailPage({super.key, required this.categoryName});

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final allProducts = [
      {'images': ['assets/images/kitchenset1.png', 'assets/images/kitchenset2.png'], 'category': 'Kitchen set', 'title': 'Modern Kitchen Full Set', 'description': '...', 'likes': 52},
      {'images': ['assets/images/kitchenset2.png'], 'category': 'Kitchen set', 'title': 'Classic Wood Kitchen', 'description': '...', 'likes': 78},
      {'images': ['assets/images/kasur1.png', 'assets/images/kasur2.png'], 'category': 'Mater Bedroom', 'title': 'Elegant Grey Bedroom', 'description': '...', 'likes': 12},
      {'images': ['assets/images/kasur2.png'], 'category': 'Mater Bedroom', 'title': 'Minimalist Bed Frame', 'description': '...', 'likes': 38},
    ];

    final filteredProducts = allProducts.where((p) => p['category'] == widget.categoryName).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black87), onPressed: () => Navigator.of(context).pop()),
        title: const Text('DETAIL CATEGORY', style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54, size: 28), onPressed: () {}), const SizedBox(width: 8)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: const BoxDecoration(color: Color(0xFF4A3A2A), borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Category', style: TextStyle(color: Colors.white70, fontSize: 14)),
                Text(widget.categoryName, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16.0, mainAxisSpacing: 16.0, childAspectRatio: 0.7),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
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
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(currentIndex: _selectedIndex, onTap: _onItemTapped),
    );
  }
}