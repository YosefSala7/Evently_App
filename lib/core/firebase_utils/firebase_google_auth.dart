import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class FirebaseGoogleAuth {
  static Future<bool> SignIn() async {
    try {
      final googleSignIn = GoogleSignIn.instance;
      googleSignIn.initialize(
        serverClientId: "130974939373-i7e8uirgaj1p8m2jpm3ntkn2e56gf4ji.apps.googleusercontent.com",
      );
      final googleUser = await googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      return await Future.value(true);
    } catch (e) {
      return await Future.value(false);
    }
  }
}
