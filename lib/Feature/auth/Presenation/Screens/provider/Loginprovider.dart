import 'package:fire_bse/Feature/auth/Domain/entity/login_entity.dart';
import 'package:fire_bse/Feature/auth/Domain/usecase/google_signin_usecase.dart';
import 'package:fire_bse/Feature/auth/Domain/usecase/login_usecase.dart';
import 'package:flutter/material.dart';

class Loginprovider extends ChangeNotifier {
  final Loginusecase usecase;
  final GoogleSigninUsecase googlesignusecase;

  Loginprovider(this.googlesignusecase, {required this.usecase});
  bool isLoading = false;
  bool isgoogleLoading = false;
  String? error;
  bool isSuccess = false;
  Future<void> login(LoginEntity entity) async {
    isLoading = true;
    error = null;
    isSuccess = false;
    notifyListeners();
    try {
      await usecase.Login(entity);
      isSuccess = true;
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> SignInWithgoogle() async {
    isgoogleLoading = true;
    error = null;
    isSuccess = false;
    notifyListeners();
    try {
      await googlesignusecase.Googlesignin();
      isSuccess = true;
    } catch (e) {
      error = e.toString();
    }
    isgoogleLoading =false;
    notifyListeners();
  }

  Future<void>googleSignOut()async{
    isgoogleLoading = true;
    error = null;
    isSuccess = false;
    notifyListeners();

    try {
      await googlesignusecase.GoogleSignout();
      isSuccess =true;
    } catch (e) {
      error = e.toString();

    }
 isgoogleLoading = true;
 notifyListeners();
  }
}
