import 'package:get/get.dart';
import 'package:mini_pos/models/product_model.dart';

class DetailProductController extends GetxController{
  // late Product product;

  late int id;
  late String namaProduk;
  late String harga;
  late String rating;
  late String reviews;
  late String image;
  late String deskripsi;

  @override
  void onInit(){
    super.onInit();

    final data = Get.arguments;
    id = data['id'];
    namaProduk = data['title'];
    harga = data['price'].toString();
    rating = data['rating'].toString();
    reviews = data['reviews'].toString();
    image = data['images'].toString();
    deskripsi = data['description'].toString();
  }
}