import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../menu/cart.dart';
import '../menu/checkout.dart';
import '../menu/home.dart';
import '../menu/profile.dart';

class MainmenuController extends GetxController{
  final RxInt selectedIndex = 0.obs;

  final List<Widget> listPages = [
    Home(),
    Cart(),
    Checkout(),
    Profile(),
  ];

  void changePage(int index){
    selectedIndex.value = index;
  }
}