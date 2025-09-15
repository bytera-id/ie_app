// lib/screens/favorite_page.dart

import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import '../widgets/product_card_widget.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = [
      {'images': ['assets/images/kitchenset1.png', 'assets/images/kitchenset2.png'], 'category': 'Kitchen Set', 'title': 'Modern klasik Mater Ba...', 'description': '...', 'likes': 52},
      {'images': ['assets/images/kasur1.png', 'assets/images/kasur2.png'], 'category': 'Mater Bedroom', 'title': 'Modern klasik Mater Ba...', 'description': '...', 'likes': 12},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black87), onPressed: () {}),
        title: const Text('FAVORITE KAMU', style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54, size: 28), onPressed: () {}), const SizedBox(width: 8)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: favoriteProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16.0, mainAxisSpacing: 16.0, childAspectRatio: 0.7),
            itemBuilder: (context, index) {
              final product = favoriteProducts[index];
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
    );
  }
}