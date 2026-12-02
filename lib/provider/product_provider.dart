import 'package:flutter/foundation.dart';
import 'package:flutter_quiz_ecommeric/model/product_model.dart';
import 'package:flutter_quiz_ecommeric/service/product_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? product;
  Future<void> getproductpro() async {
    product = await ProductService.getprouduct();
    notifyListeners();
  }
}
