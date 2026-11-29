import 'package:get/get.dart';
import 'package:http/http.dart' as httpp;

import '../models/product_model.dart';

class ProductController extends GetxController{
  var isLoading = false.obs;
  var productList = <Product>[].obs;

  @override
  void onInit(){
    super.onInit();
    getProduct();
  }

  Future<void> getProduct() async{
    try{
      isLoading.value = true;
      final url = Uri.parse("https://dummyjson.com/products");
      final response = await httpp.get(url);
      isLoading.value = false;
      if(response.statusCode == 200){
        final data = productModelFromJson(response.body);
        productList.assignAll(data.products);
      }else{
        Get.snackbar('Error', 'Failed to get product');
      }
    }catch(err){
      Get.snackbar('Error', err.toString());
    }
  }
}