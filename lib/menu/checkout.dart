
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/cart_controller.dart';
import '../controller/checkout_controller.dart';

class Checkout extends StatelessWidget {
  Checkout({super.key});

  final cartController = Get.find<CartController>();
  final controller = Get.put(CheckoutController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),

      body: Obx(() {
        double subtotal = controller.subtotal;
        double diskon = controller.totalDiskon;
        double ppn = controller.totalPPN;
        double totalBayar = controller.totalBayar;

        return Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Ringkasan Pesanan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: ListView.builder(
                  itemCount: cartController.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartController.cartItems[index];

                    return ListTile(
                      leading: Image.network(
                        item['image'],
                        width: 50,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.image);
                        },
                      ),

                      title: Text(item['title']),

                      subtitle: Text(
                        '${item['quantity']} x \$${item['price']}',
                      ),

                      trailing: Text(
                        '\$${(item['price'] * item['quantity']).toStringAsFixed(0)}',
                      ),
                    );
                  },
                ),
              ),

              const Divider(),

              const Text(
                'Rincian Pembayaran',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Subtotal'),
                  Text('\$${subtotal.toStringAsFixed(0)}'),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Diskon (${(controller.diskonPersen * 100).toStringAsFixed(0)}%)',
                  ),
                  Text('- \$${diskon.toStringAsFixed(0)}'),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('PPN (11%)'),
                  Text('\$${ppn.toStringAsFixed(0)}'),
                ],
              ),

              const Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  Text(
                    '\$${totalBayar.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.buatPesanan();
                  },
                  child: const Text('Buat Pesanan'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
