import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController{
  TextEditingController hargaController = TextEditingController();
  TextEditingController diskonController = TextEditingController();
  TextEditingController ppnController = TextEditingController();

  var hargaAwal = 0.0.obs;
  var diskon = 0.0.obs;
  var hargaSetelahDiskon = 0.0.obs;
  var ppn = 0.0.obs;
  var totalHarga = 0.0.obs;

  void hitungTotal(){
    double harga = double.tryParse(hargaController.text) ?? 0;
    double diskonPersen = double.tryParse(diskonController.text) ?? 0;
    double ppnPersen = double.tryParse(ppnController.text) ?? 0;


    hargaAwal.value = harga;
    diskon.value = harga * (diskonPersen / 100);

    hargaSetelahDiskon.value = harga - diskon.value;

    ppn.value = hargaSetelahDiskon.value * ppnPersen / 100;

    totalHarga.value = hargaSetelahDiskon.value + ppn.value;
  }

  void reset(){
    hargaController.clear();
    diskonController.clear();
    ppnController.clear();

    hargaAwal.value = 0;
    diskon.value = 0;
    hargaSetelahDiskon.value = 0;
    ppn.value = 0;
    totalHarga.value = 0;
  }

  @override
  void onClose(){
    hargaController.dispose();
    diskonController.dispose();
    ppnController.dispose();
  }
}