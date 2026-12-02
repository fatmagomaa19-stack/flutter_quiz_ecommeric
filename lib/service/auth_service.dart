import 'package:dio/dio.dart';
import 'package:flutter_quiz_ecommeric/model/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      print("LOGIN RESPONSE: ${response.data}");
      AuthModel model = AuthModel.fromJson(response.data);
      print("LOGIN DATA: ${model.data}");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", model.data!["token"]);

      return model;
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<AuthModel> register({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
            "name": name,
          "phone": phone,
          "email": email,
          "password": password,
        },
      );

print(response.data);

      return AuthModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
