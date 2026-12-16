import 'package:evently/core/data/models/auth_request.dart';
import 'package:evently/core/services/toast_services.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class FarebaseAuthServices {
  static Future<bool> signIn(SignInRequest user) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: user.email,
        password: user.password,
      );
      SnackBarSevices.showSuccessMeassage("Logged Up successfully");
      return await Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        SnackBarSevices.showErrorMeassage('No user found for that email.');
      } else if (e.code == 'invalid-credential') {
        SnackBarSevices.showErrorMeassage(
          'Wrong password provided for that user.',
        );
      }
      return await Future.value(false);
    }
  }

  static Future<bool> signUp(SignUpRequest user) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email.trim(),
            password: user.password,
          );
      await credential.user!.updateDisplayName(user.name);
      SnackBarSevices.showSuccessMeassage("Signed Up successfully");
      return await Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        SnackBarSevices.showErrorMeassage('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        SnackBarSevices.showErrorMeassage(
          'The account already exists for that email.',
        );
      }else{
        SnackBarSevices.showErrorMeassage(
        e.toString(),
        );
      }
      return await Future.value(false);
    } catch (e) {
      SnackBarSevices.showErrorMeassage(e.toString());
      return await Future.value(false);
    }
  }



    static Future<bool> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      return await Future.value(true);
    } catch (e) {
      return await Future.value(false);
    }
  }
}
