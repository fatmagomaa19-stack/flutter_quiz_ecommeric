import 'package:dio/dio.dart';
import 'package:flutter_quiz_ecommeric/model/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartsModel> getcart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print("CART STATUS: ${response.statusCode}");
print("CART RESPONSE: ${response.data}");
      return CartsModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> addtocart({
    required int productId,
    required num quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
data: {
  "productId": productId,
  "quantity": quantity,
},      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> Updatetocart({
    required int cartid,
    required num quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"quantity": quantity},
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> deletetocart({required int cartid}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
