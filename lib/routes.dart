import 'package:get/get.dart';
import 'package:mini_pos/pages/detail_product.dart';
import 'package:mini_pos/pages/login_mini_pos.dart';
import 'package:mini_pos/pages/ProductPage.dart';
import 'package:get/get.dart';
import 'package:mini_pos/pages/main_menu_page.dart';

import 'menu/checkout.dart';


class Routes {
  static const String loginPage = '/loginPage';
  static const String productPage = '/productPage';
  static const String mainMenuPage = '/mainMenuPage';
  static const String detailProduct = '/detailProduct';
  static const String chekout = '/checkout';

  static final pages = [
    GetPage(name: loginPage, page: () => LoginMiniPos()),
    GetPage(name: productPage, page: () => Productpage()),
    GetPage(name: mainMenuPage, page: () => MainMenuPage()),
    GetPage(name: detailProduct, page: () => DetailProduct()),
    GetPage(name: chekout, page: () => Checkout()),
  ];
}