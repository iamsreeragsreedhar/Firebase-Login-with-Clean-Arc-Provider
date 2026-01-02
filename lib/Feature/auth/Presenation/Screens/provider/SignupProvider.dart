import 'package:fire_bse/Feature/auth/Domain/entity/signup_entity.dart';
import 'package:fire_bse/Feature/auth/Domain/usecase/signnup_usecase.dart';
import 'package:flutter/material.dart';

class SignupProvider extends ChangeNotifier {
  final SignupUsecase usecase;

  SignupProvider({required this.usecase});
  bool isLoading = false;
  String? error;
  bool isSuccess = false;

  Future<void> Signuup(SignupEntity entity) async {
    isLoading = true;
    error = null;
    isSuccess = false;
    notifyListeners();

    try {
      await usecase.Signup(entity);
      isSuccess = true;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
