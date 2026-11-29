import 'package:get/get.dart';

class CartController extends GetxController {
  var cartItems = [].obs;

  // Menambahkan produk
  void addToCart(Map<String, dynamic> produk) {
    int index = cartItems.indexWhere(
          (item) => item['id'] == produk['id'],
    );

    if (index != -1) {
      cartItems[index]['quantity']++;
      cartItems.refresh();
    } else {
      produk['quantity'] = 1;
      cartItems.add(produk);
    }
  }

  // Menambah jumlah
  void tambah(int index) {
    cartItems[index]['quantity']++;
    cartItems.refresh();
  }

  // Mengurangi jumlah
  void kurang(int index) {
    if (cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity']--;
    } else {
      cartItems.removeAt(index);
    }

    cartItems.refresh();
  }

  // Menghapus produk
  void hapus(int index) {
    cartItems.removeAt(index);
  }

  // Total harga
  double get totalHarga {
    double total = 0;

    for (var item in cartItems) {
      total += item['price'] * item['quantity'];
    }

    return total;
  }

  int get totalQuantity {
    int total = 0;

    for (var item in cartItems) {
      total += item['quantity'] as int;
    }

    return total;
  }
}