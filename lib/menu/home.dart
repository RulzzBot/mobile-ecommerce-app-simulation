import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos/controller/product_controller.dart';
import 'package:mini_pos/routes.dart';

import '../controller/cart_controller.dart';

class Home extends StatelessWidget {

  final controller = Get.put(ProductController());
  final cartController = Get.find<CartController>();
  final produk;
  Home({super.key, this.produk});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
        body: Obx(
            () => RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                color: Colors.blue,
                edgeOffset: 0,
                displacement: 30,
                onRefresh: () async {
                  await controller.getProduct();
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: controller.productList.length,
                    itemBuilder: (context, index){
                      final produk = controller.productList[index];

                      return Dismissible(
                        key: ValueKey(produk.id),
                        direction: DismissDirection.startToEnd,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(
                              Icons.delete,
                              color: Colors.white
                          ),
                        ),

                        onDismissed: (direction){
                          controller.productList.removeAt(index);
                          Get.snackbar("Produk Dihapus", "Produk Berhasil dihapus");
                        },

                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 3, 10, 3),
                          child: Card(
                            elevation: 3,
                            child: InkWell(
                              onTap: (){
                                Get.toNamed(
                                  Routes.detailProduct,
                                  arguments: {
                                    'id': produk.id,
                                    'title': produk.title,
                                    'description': produk.description,
                                    'price': produk.price,
                                    'rating': produk.rating,
                                    'stock': produk.stock,
                                    'images': produk.thumbnail,
                                  }
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(6),
                                child: ListTile(
                                  leading: SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: Image.network(
                                      produk.thumbnail,
                                      fit: BoxFit.contain,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(Icons.error);
                                      },
                                    )
                                  ),
                                  title: Text(produk.title),
                                  subtitle: Text(produk.price.toString()),
                                  trailing: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue, // Warna background tombol
                                      foregroundColor: Colors.white, // Warna teks & ikon tombol
                                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8), // Mengatur kebulatan sudut
                                      ),
                                    ),
                                    onPressed: () {
                                      // Aksi saat produk ditambahkan ke keranjang
                                      cartController.addToCart({
                                        'id': produk.id,
                                        'title': produk.title,
                                        'price': produk.price,
                                        'image': produk.thumbnail,
                                      });
                                    },
                                    child: Icon(Icons.add_shopping_cart),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
            )
      ),
    );
  }
}
