import 'package:chat_app/Componets/buttonModel.dart';
import 'package:chat_app/Constants.dart';
import 'package:chat_app/Pages/Chat_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../Componets/TextField.dart';
import 'SingUp_page.dart';

class loging extends StatefulWidget {
  static String id='Login_page';
  @override
  State<loging> createState() => _logingState();
}

class _logingState extends State<loging> {
  String? Email;

  String? Password;

  GlobalKey<FormState> formKey = GlobalKey();

  bool isLoading=false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall:isLoading ,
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
                  ontap: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading=true;
                      setState(() {

                      });
                      try {
                        await loginUser();
                        Navigator.pushNamed(context, chat_page.id,arguments: Email);
                      } on FirebaseAuthException catch (ex) {
                        if(ex.code=='user-not-found') {
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text('error'),
                              content: Text('User not found'),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text('OK'))
                              ],
                            );
                          });
                        }
                        else if(ex.code ==  'wrong-password'){
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text('error'),
                              content: Text('the password is wrong'),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text('OK'))
                              ],
                            );
                          });
                        }
                        else{
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text('error'),
                              content: Text(ex.code),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text('OK'))
                              ],
                            );
                          });
                        }
                      }
                    }
                    isLoading=false;
                    setState(() {
                    });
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
                        Navigator.pushNamed(
                          context,
                          singUp.id,
                        ); // لان ال id static بستدعي عن طريق اسم الكلاس مو obj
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
  }

  Future<void> loginUser() async {
      UserCredential user = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: Email!,
          password: Password!,
        );
  }
}
