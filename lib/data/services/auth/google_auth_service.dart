import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static const String serClientId =
      "919045074926-umcidqje732c3ha9v61oqboj9ueeqpav.apps.googleusercontent.com";
      
  final GoogleSignIn signIn = GoogleSignIn.instance;

  Future<String?> signInWithGoogle() async {
    await signIn.initialize(
      serverClientId: serClientId,
    );
    final result = await signIn.attemptLightweightAuthentication();
    if (result != null) {
      return result.authentication.idToken;
    }

    final interactive = await signIn.authenticate();

    return interactive.authentication.idToken;
  }
}