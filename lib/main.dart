import 'package:flutter/material.dart';
import 'package:mini_pos/controller/cart_controller.dart';
import 'package:mini_pos/routes.dart';
import 'package:get/get.dart';

void main() {
  Get.put(CartController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      initialRoute: Routes.loginPage,
      getPages: Routes.pages,
    );
  }
}
