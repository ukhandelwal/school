import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  var bodyValue = 0.obs;

  updateValue(int value){
    bodyValue(value);
  }
}