import 'package:flutter/material.dart';
import 'package:flutter_quiz_ecommeric/model/auth_model.dart';
import 'package:flutter_quiz_ecommeric/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;
  Future<bool> loginprovider({
    required String email,
    required String password,
  }) async {
    final response = await AuthService.login(email: email, password: password);
    auth = response;
    return response.status;
  }

  Future<bool> registerprovider({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final response = await AuthService.register(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
    auth = response;
    return response.status;
  }
}
