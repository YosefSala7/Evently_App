import 'package:evently/core/data/models/auth_request.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class FarebaseAuthServices {
  static void signIn() {}
  static Future<bool> signUp(AuthRequest user) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email,
            password: user.password,
          );
          return await Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
      return await Future.value(false);
    } catch (e) {
      print(e);
      return await Future.value(false);
    }
  }
}
