import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../Componets/TextField.dart';
import '../Componets/buttonModel.dart';
import '../Constants.dart';
import '../cubits/login/login_cubit.dart';
import 'Chat_page.dart';
import 'SingUp_page.dart';

class loging extends StatefulWidget {
  static String id = 'loging';

  const loging({super.key});

  @override
  State<loging> createState() => _logingState();
}

class _logingState extends State<loging> {
  String? Email;
  String? Password;
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushNamed(context, chat_page.id, arguments: Email);
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.messege)));
        }
      },
      builder: (context, state) {
        bool isLoading = state is LoginLoading;

        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    SizedBox(height: 80),
                    Image.asset('assets/images/scholar.png', height: 100),
                    Center(
                      child: Text(
                        'Scholar Chat',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Pacifico',
                          fontSize: 30,
                        ),
                      ),
                    ),
                    SizedBox(height: 80),
                    Row(
                      children: [
                        Text(
                          'Login',
                          style: TextStyle(color: Colors.white, fontSize: 24),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    text_field_comp(
                      text: 'Email',
                      onchange: (data) {
                        Email = data;
                      },
                    ),
                    SizedBox(height: 10),
                    text_field_comp(
                      obScure: true,
                      text: 'Password',
                      onchange: (data) {
                        Password = data;
                      },
                    ),
                    SizedBox(height: 25),
                    buttonModel(
                      text: 'Login',
                      ontap: () {
                        if (formKey.currentState!.validate()) {
                          BlocProvider.of<LoginCubit>(context).loginUser(
                            Email: Email!,
                            Password: Password!,
                          );
                        }
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'don\'t have an account? ',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, singUp.id);
                          },
                          child: Text(
                            '  Sign Up',
                            style: TextStyle(
                              color: Color(0xffC7EDE6),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}