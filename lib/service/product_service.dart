import 'package:dio/dio.dart';
import 'package:flutter_quiz_ecommeric/model/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<ProductsModel> getprouduct() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductsModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
