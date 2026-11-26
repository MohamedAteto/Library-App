import 'package:flutter/material.dart';
import 'package:library_app/models/auth_model.dart';
import 'package:library_app/services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<void> SignUpFromProvider({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    authModel = await AuthServices.SignUp(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );

    notifyListeners();
  }

  Future<void> LoginFromProvider({
    required String email,
    required String password,
  }) async {
    authModel = await AuthServices.Login(email: email, password: password);

    notifyListeners();
  }
}
