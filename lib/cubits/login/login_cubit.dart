import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> loginUser({required String Email,required String Password}) async {
    emit(LoginLoading());
    try {
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: Email, password: Password);
      emit(LoginSuccess());
    }on FirebaseAuthException catch(ex){
      if (ex.code == 'user-not-found') {
        emit(LoginFailure(messege: 'user not found'));
      } else if (ex.code == 'wrong-password') {
        emit(LoginFailure(messege: 'wrong password'));
      }
    }

    catch (e) {
      emit(LoginFailure(messege: 'something is wrong'));
    }
  }

}
