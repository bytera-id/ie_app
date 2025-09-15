import 'package:flutter/material.dart';
import '../screens/product_detail_page.dart'; // Impor halaman detail produk
import 'product_card_widget.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy produk dengan detail yang lebih lengkap
    final products = [
      {
        'images': ['assets/images/kitchenset1.png', 'assets/images/kitchenset2.png'],
        'category': 'Kitchen Set',
        'title': 'Modern klasik Kitchen set Color pastel green',
        'description': 'Dapur yang tidak hanya fungsional, tapi juga penuh gaya. Kitchen set modern klasik dengan sentuhan warna pastel green ini adalah pilihan tepat. Desain elegan dipadukan dengan nuansa hangat yang membuat dapur terasa luas, rapi, dan nyaman untuk beraktivitas. Pencahayaan built-in memberikan kesan mewah sekaligus praktis untuk kebutuhan sehari-hari.',
        'likes': 52,
      },
      {
        'images': ['assets/images/kasur1.png', 'assets/images/kasur2.png'],
        'category': 'Mater Bedroom',
        'title': 'Elegant Grey Bedroom Set',
        'description': 'Ingin memiliki kamar yang elegan? Set kamar tidur ini adalah pilihan tepat. Desain elegan dipadukan dengan nuansa hangat yang membuat istirahat terasa nyaman dan berkualitas.',
        'likes': 12,
      },
      {
        'images': ['assets/images/kasur2.png'],
        'category': 'Mater Bedroom',
        'title': 'Minimalist Bed Frame',
        'description': 'Frame tempat tidur minimalis yang cocok untuk berbagai gaya interior. Dibuat dari material berkualitas tinggi yang kokoh dan tahan lama.',
        'likes': 38,
      },
      {
        'images': ['assets/images/kitchenset2.png'],
        'category': 'Kitchen Set',
        'title': 'Classic Dark Wood Kitchen',
        'description': 'Hadirkan nuansa klasik dan mewah di dapur Anda dengan set kitchen kayu gelap ini. Memberikan kesan hangat dan elegan pada ruangan.',
        'likes': 78,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          // Tampilkan gambar pertama dari daftar gambar sebagai thumbnail
          imageUrl: (product['images'] as List<String>)[0],
          category: product['category'] as String,
          title: product['title'] as String,
          // Aksi yang dijalankan saat kartu diklik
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
    );
  }
}