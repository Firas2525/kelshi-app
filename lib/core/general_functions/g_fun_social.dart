import 'dart:developer';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:super_app/app.dart';

class GFunSocial {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    serverClientId:
        '565119088329-k65aqbltsbetac1936nccvv4tqb3lgg0.apps.googleusercontent.com',
    // clientId:  '565119088329-k65aqbltsbetac1936nccvv4tqb3lgg0.apps.googleusercontent.com',
    scopes: <String>[
      'email',
      'profile',
    ],
  );

  /// prompt user to sign in with google and return tokens
  static Future<Map<String, String>?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) {
        // user canceled
        return null;
      }

      final GoogleSignInAuthentication auth = await account.authentication;

      // send these tokens to your backend API
      return {
        'idToken': auth.idToken ?? '',
        'accessToken': auth.accessToken ?? '',
      };
    } catch (e) {
      log('Error: ${e}');
      App.snackBar(body: "Google sign in error: $e", isSucess: false);
      return null;
    }
  }

  static Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
