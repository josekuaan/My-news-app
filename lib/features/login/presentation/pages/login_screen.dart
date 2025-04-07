import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:newsapp/features/common/app_button.dart';
import 'package:newsapp/features/common/app_text_fieldds.dart';
import 'package:newsapp/features/login/data/bloc/login_cubit.dart';
import 'package:newsapp/features/news/views/view_news_screen.dart';
import 'package:newsapp/session/session_manager.dart';
import 'package:newsapp/utils/ui_mixin.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with UIToolMixin {

  var formKey = GlobalKey<FormState>();
  ValueNotifier<bool> isLoading = ValueNotifier(false);
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  var validateEmail = MultiValidator([
    RequiredValidator(errorText: "Email is required"),
    EmailValidator(errorText: "Invalid email address"),
  ]);
  late LoginCubit loginCubit;

  bool rememberMe = false;
  bool mfaRequired = false;
  bool isAuth = false;
  String? pin;

  @override
  void initState() {
    loginCubit = LoginCubit();

    super.initState();
  }

  submit() async {
    if (formKey.currentState!.validate()) {
      loginCubit.login({"userName":emailController.text,"password":passwordController.text});
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<LoginCubit, LoginState>(
          bloc: loginCubit,
          listener: (context, state) {
            print(state);
            if (state is LoginLoading) {
             setState(() {
               isLoading.value = true;
             });
            }

            if (state is LoginSuccess) {
              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => ViewNewsScreen(),
                  ),
                      (ctx) => false);

              setState(() {
                isLoading.value = false;
              });
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Expanded(
                  child: Form(
                    key: formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: ListView(
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Login To Account",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFamily: "SourceSanPro",
                            color: Colors.black,
                            fontSize: 24,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text("Email Address",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "SourceSanPro",
                              color: Colors.black,
                              fontSize: 16,
                            )),
                        SizedBox(height: 10),
                        AppTextField(
                          controller: emailController,
                          hintText: "E.g name@domain.com",
                          validator: validateEmail,
                        ),
                        SizedBox(height: 20),
                        Text("Password",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "SourceSanPro",
                              color: Colors.black,
                              fontSize: 16,
                            )),
                        SizedBox(height: 10),
                        AppPassword(
                          controller: passwordController,
                          hintText: "*******",
                          validator: RequiredValidator(
                              errorText: "Password is required"),
                        ),
                      ],
                    ),
                  ),
                ),
                ValueListenableBuilder(
                    valueListenable: isLoading,
                    builder: (context, bool val, _) {
                      return AppButton.blueButton(
                          buttonState: val
                              ? AppButtonState.loading
                              : AppButtonState.idle,
                          apply: submit,
                          name: "Login",
                          context);
                    }),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
