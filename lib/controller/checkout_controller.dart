
import 'package:get/get.dart';
import 'cart_controller.dart';

class CheckoutController extends GetxController {
  final cartController = Get.find<CartController>();

  // Persentase diskon dan PPN
  // double diskonPersen = 0.10;
  double ppnPersen = 0.11;

  double get diskonPersen{
    if(subtotal >= 50){
      return 0.15;
    }else{
      return 0.10;
    }
  }

  // Menghitung subtotal
  double get subtotal {
    return cartController.totalHarga;
  }

  // Menghitung diskon
  double get totalDiskon {
    return subtotal * diskonPersen;
  }

  // Menghitung harga setelah diskon
  double get hargaSetelahDiskon {
    return subtotal - totalDiskon;
  }

  // Menghitung PPN
  double get totalPPN {
    return hargaSetelahDiskon * ppnPersen;
  }

  // Menghitung total pembayaran
  double get totalBayar {
    return hargaSetelahDiskon + totalPPN;
  }

  // Menghitung jumlah barang
  int get jumlahBarang {
    return cartController.totalQuantity;
  }

  // Format mata uang Dollar
  String formatDollar(double harga) {
    return '\$${harga.toStringAsFixed(2)}';
  }

  // Proses pesanan
  void buatPesanan() {
    if (cartController.cartItems.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Keranjang masih kosong',
      );
      return;
    }

    cartController.cartItems.clear();

    Get.snackbar(
      'Berhasil',
      'Pesanan berhasil dibuat',
    );

    Get.back();
  }
}
