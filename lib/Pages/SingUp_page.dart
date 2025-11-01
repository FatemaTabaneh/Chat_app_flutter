import 'package:chat_app/Componets/buttonModel.dart';
import 'package:chat_app/Constants.dart';
import 'package:chat_app/Pages/Chat_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../Componets/TextField.dart';

class singUp extends StatefulWidget {
  static String id = 'SingUp_page';

  @override
  State<singUp> createState() => _singUpState();
}

class _singUpState extends State<singUp> {
  String? Email;

  String? Password;

  bool isLoading=false;

  GlobalKey<FormState> formKey=GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall:isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key:formKey ,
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
                      'Sing Up',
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
                  text: 'Sing Up',
                  ontap: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading=true;
                      setState(() {
                      });
                      try {
                        await signUpUser();
                        Navigator.pushNamed(context, chat_page.id,arguments: Email);
                      } on FirebaseAuthException catch (ex) {
                        if (ex.code == 'weak-password') {
                          showDialog(context: context, builder: (context){
                            return AlertDialog(
                              title: Text('error'),
                              content: Text('weak password'),
                              actions: [
                                TextButton(onPressed: (){
                                  Navigator.pop(context);
                                }, child: Text('OK'))
                              ],
                            );
                          });
                        } else if (ex.code == 'email-already-in-use') {
                          showDialog(context: context, builder: (context){
                            return AlertDialog(
                              title: Text('error'),
                              content: Text('email already in use'),
                              actions: [
                                TextButton(onPressed: (){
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
                      'already have an account? ',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        '  Login',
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

  Future<void> signUpUser() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: Email!, password: Password!);
  }
}
