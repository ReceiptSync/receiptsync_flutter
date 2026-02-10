import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../utils/custom_loader.dart';

class AuthService {
  AuthService._internal();
  static final instance = AuthService._internal();
  factory AuthService() => instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  String serverClientId = "36240854720-uis13mfsmm4q2t21gdenbj78qbq7mk3i.apps.googleusercontent.com";

  // -- Google Sign-In -----------------------------------------------------
  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    // Android / iOS
    try {
      LoadingDialog.show(context);
      final GoogleSignIn? signIn = await GoogleSignIn.instance;
      await signIn?.initialize(serverClientId: serverClientId);
      final GoogleSignInAccount? googleUser = await signIn?.authenticate(scopeHint: ['email', 'https://www.googleapis.com/auth/userinfo.profile']);
      if (googleUser == null) {
        throw FirebaseAuthException(code: 'ERROR_ABORTED_BY_USER', message: 'Sign in aborted by user');
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
      return await _auth.signInWithCredential(credential);
    } catch (e) {
     if(kDebugMode)  print(e);
    } finally {
      LoadingDialog.dismiss(context);
    }
    return null;
  }

  // -- Apple Sign-In ------------------------------------------------------
  // Apple requires a secure nonce when using Firebase. We generate one here.
  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final rand = Random.secure();
    return List.generate(length, (_) => charset[rand.nextInt(charset.length)]).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<Map<String, dynamic>?> signInWithApple(BuildContext context) async {
    // Only available on iOS / macOS / web (web flows differ). We attempt to support
    // mobile flows here. On Android Apple Sign-In is not supported by the native
    // Apple SDK; you can use a web flow instead.
    try {
      LoadingDialog.show(context);
      // Create and hash nonce
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      // Request credential from Apple
      final appleCredential = await SignInWithApple.getAppleIDCredential(scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName], nonce: nonce);

      // Create an OAuth credential for Firebase
      final oauthCredential = OAuthProvider('apple.com').credential(idToken: appleCredential.identityToken, rawNonce: rawNonce, accessToken: appleCredential.authorizationCode);
      //if(kDebugMode)  print((oauthCredential));
      //if(kDebugMode)  print((appleCredential));
      var cred = await _auth.signInWithCredential(oauthCredential);
      //if(kDebugMode)  print((cred.user));
      //if(kDebugMode)  print((cred.additionalUserInfo));
      //if(kDebugMode)  print((cred.credential));
      String? email = cred.user?.email;
      String? givenName = appleCredential.givenName;
      String? familyName = appleCredential.familyName;
      String? fullName;

      if (givenName != null && familyName != null) {
        fullName = "${givenName.trim()} ${familyName.trim()}";
      } else if (givenName != null) {
        fullName = givenName.trim();
      } else if (familyName != null) {
        fullName = familyName.trim();
      }
      // Final return with safe fallback
     if(kDebugMode)  print(jsonEncode({"email": email ?? "", "name": fullName ?? ""}));
      return {"email": email ?? "", "name": fullName ?? ""};
    } catch (e) {
     if(kDebugMode)  print(e);
    } finally {
      LoadingDialog.dismiss(context);
    }
    return null;
  }

  // -- Sign out -----------------------------------------------------------
  Future<void> signOut() async {
    // Sign out from Firebase and Google (if used).
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
    await _auth.signOut();
  }

  Future<String?> connectGoogleSheets() async {
    try {
      // Ensure initialized once in main()
      await GoogleSignIn.instance.initialize(serverClientId: serverClientId);

      // Interactive sign-in / authenticate user
      final account = await GoogleSignIn.instance.authenticate();
      if (kDebugMode) dev.log(account.authentication.idToken.toString());

      // Request server auth code for sheets scope
      final serverAuth = await account.authorizationClient.authorizeServer([
        // 'https://www.googleapis.com/auth/spreadsheets',
        'https://www.googleapis.com/auth/drive.file',
        // 'https://www.googleapis.com/auth/drive.metadata.readonly',
      ]);

      final serverAuthCode = serverAuth?.serverAuthCode;
      if (serverAuthCode == null) {
        showToast('Permission not granted.');
      }

      if (kDebugMode) dev.log("this is auh code : ${serverAuthCode}");
      return serverAuthCode;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {}
    } catch (e) {}
    return null;
  }

  User? get currentUser => _auth.currentUser;
}
