import 'dart:developer';

import 'package:fire_bse/Core/Widgets/customTextformField.dart';
import 'package:fire_bse/Core/utils/validator.dart';
import 'package:fire_bse/Feature/HomePage/Presentation/homepage.dart';
import 'package:fire_bse/Feature/auth/Domain/entity/login_entity.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/Signup.dart';

import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/Loginprovider.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/SignupProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _testState();
}

class _testState extends State<LoginPage> {
  TextEditingController email = TextEditingController(
    text: "iamsreeragsreedhar@gmail.com",
  );
  TextEditingController password = TextEditingController(text: "sreerag1527");
  final _loginformkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Consumer<Loginprovider>(
      builder: (context, provider, child) {
        if (provider.isSuccess) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Welcome back! You’ve logged in successfully"),
              ),
            );

            email.clear();
            password.clear();

            log("Successfully logined");
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homepage()),
            );
          });
        }

        if (provider.error != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            CustomQuickAlert.error(
              confirmTextColor: Colors.black,
              titleColor: Colors.black,
              confirmBtnColor: Colors.white,
              title: 'Error',
              message: provider.error,
              onConfirm: () {
                print("ok pressed");
              },
            );
          });
        }

        return Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _loginformkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  CommonTextformfield(
                    cntrlr: email,
                    label: "email",
                    validator: (val) => Textvalidator().checkuser(val),
                  ),
                  SizedBox(height: 10),
                  CommonTextformfield(
                    cntrlr: password,
                    label: "password",
                    validator: (val) => Textvalidator().checkuser(val),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(color: Colors.black),
                      child: TextButton(
                        onPressed: provider.isLoading
                            ? null
                            : () {
                                if (_loginformkey.currentState!.validate()) {
                                  provider.login(
                                    LoginEntity(
                                      email: email.text,
                                      password: password.text,
                                    ),
                                  );
                                }
                              },
                        child: provider.isLoading
                            ? Center(
                                child: LoadingAnimationWidget.waveDots(
                                  color: const Color(0xFFEA3799),
                                  size: 40,
                                ),
                              )
                            : const Text(
                                "Log In",
                                style: TextStyle(color: Colors.white),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  (provider.isgoogleLoading)
                      ? Center(
                          child: LoadingAnimationWidget.waveDots(
                            color: const Color(0xFFEA3799),
                            size: 40,
                          ),
                        )
                      : Container(
                          color: Colors.black,
                          height: 50,
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () {
                              provider.SignInWithgoogle();
                            },
                            child: Text(
                              "Sign In with Google",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),

                  // Container(
                  //           decoration: BoxDecoration(color: Colors.black),
                  //           height: 50,
                  //           width: double.infinity,
                  //           child: Row(
                  //             mainAxisAlignment: MainAxisAlignment.center,
                  //             children: [
                  //               Image.network(
                  //                 "https://developers.google.com/identity/images/g-logo.png",
                  //                 height: 24,
                  //               ),

                  //               TextButton(
                  //                 child: const Text(
                  //                   "Sign in with Google",
                  //                   style: TextStyle(color: Colors.white),
                  //                 ),
                  //                 onPressed: () {

                  //                 },
                  //               ),
                  //             ],
                  //           ),
                  //         )
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                      context.go('/register');
                        },
                        child: Text("Register Account"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
