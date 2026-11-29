import 'package:flutter/material.dart';

import '../controller/detail_product_controller.dart';
import '../controller/cart_controller.dart';
import 'package:get/get.dart';

class DetailProduct extends StatelessWidget {
  DetailProduct({super.key});

  final controller = Get.put(DetailProductController());
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Gambar Produk
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.network(
                controller.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_not_supported,
                    size: 60,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Nama Produk
            Text(
              controller.namaProduk,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Rating dan Reviews
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.orange,
                  size: 20,
                ),
                const SizedBox(width: 5),

                Text(
                  controller.rating,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 8),

                Text(
                  '${controller.reviews} Reviews',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Harga
            Text(
              '\$${controller.harga}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 15),

            // Nama Toko
            Row(
              children: [
                const Icon(
                  Icons.store,
                  color: Colors.blue,
                ),
                const SizedBox(width: 8),
              ],
            ),

            const SizedBox(height: 25),

            // Deskripsi
            const Text(
              'Deskripsi Produk',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              controller.deskripsi,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.grey,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            // Tombol Beli
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      cartController.addToCart({
                        'id': controller.id,
                        'title': controller.namaProduk,
                        'price': double.parse(controller.harga),
                        'image': controller.image,
                      });
                      Get.snackbar(
                        'Berhasil',
                        'Produk ditambahkan ke keranjang',
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Keranjang'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      side: BorderSide.none,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.snackbar(
                        'Berhasil',
                        'Melanjutkan ke checkout',
                      );
                    },
                    icon: const Icon(Icons.shopping_bag),
                    label: const Text('Beli Sekarang'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
