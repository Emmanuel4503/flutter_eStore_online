import 'package:get/get.dart';

class ProductController extends GetxController {
  var selectedColor = 0.obs;
  var selectedProduct = 0.obs; 

  void changeColor(int index) {
    selectedColor.value = index;
  }

  void changeProduct(int id) {        
    selectedProduct.value = id;
  }
}