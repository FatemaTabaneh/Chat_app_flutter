import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());
  Future<void> signUpUser({required String Email,required String Password}) async {
   emit(RegisterLoading());
    try {
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: Email, password: Password);
      emit(RegisterSuccess());
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'weak-password') {
       emit(RegisterFailure(messege: 'Weak Password'));
      } else if (ex.code == 'email-already-in-use') {
        emit(RegisterFailure(messege: 'Email Already In Use'));
      }
    }
    on Exception catch (e) {
      emit(RegisterFailure(messege: 'something is wrong'));
    }
  }
}
