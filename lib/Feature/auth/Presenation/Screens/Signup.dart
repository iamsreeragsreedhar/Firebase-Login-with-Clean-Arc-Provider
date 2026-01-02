import 'dart:developer';

import 'package:fire_bse/Core/Widgets/customTextformField.dart';
import 'package:fire_bse/Core/utils/validator.dart';
import 'package:fire_bse/Feature/auth/Domain/entity/signup_entity.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/Login.dart';

import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/SignupProvider.dart';
import 'package:fire_bse/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignInState();
}

class _SignInState extends State<Signup> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();
  TextEditingController user = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Consumer<SignupProvider>(
      builder: (context, provider, child) {
        if (provider.isSuccess) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // ScaffoldMessenger.of(
            //   context,
            // ).showSnackBar(const SnackBar(content: Text("Signup Successful")));

            CustomQuickAlert.success(
              confirmTextColor: Colors.black,

              titleColor: Colors.black,
              confirmBtnColor: Colors.white,
              title: 'Success',
              message: "Account created successfully",
              onConfirm: () {
                context.go('/login');
              },
            );

            user.clear();
            email.clear();
            password.clear();
            confirmpassword.clear();

           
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
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),
                  CommonTextformfield(
                    cntrlr: user,
                    label: "Username",
                    validator: (val) => Textvalidator().checkuser(val),
                  ),
                  SizedBox(height: 10),
                  CommonTextformfield(
                    cntrlr: email,
                    label: "email",
                    validator: (val) => Textvalidator().checkMail(val),
                  ),
                  SizedBox(height: 10),
                  CommonTextformfield(
                    cntrlr: password,
                    label: "password",
                    validator: (val) => Textvalidator().chekPassword(val),
                  ),

                  SizedBox(height: 10),
                  CommonTextformfield(
                    cntrlr: confirmpassword,
                    label: "Confirm password",
                    validator: (val) => Textvalidator().chekPassword(val),
                  ),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black87,
                    ),
                    height: 50,
                    width: 400,
                    child: TextButton(
                      onPressed: provider.isLoading
                          ? null
                          : () {
                              if (_formkey.currentState!.validate()) {
                                provider.Signuup(
                                  SignupEntity(
                                    name: user.text,
                                    email: email.text,
                                    password: password.text,
                                  ),
                                );
                              }
                            },
                      child: provider.isLoading
                          ? LoadingAnimationWidget.waveDots(
                              color: const Color(0xFFEA3799),
                              size: 40,
                            )
                          : Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already Have account ..?",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.go('/login');
                        },
                        child: Text("Login Account"),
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
