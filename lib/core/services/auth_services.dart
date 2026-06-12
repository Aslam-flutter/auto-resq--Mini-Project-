import 'dart:developer';

import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/model/auth_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthServices {
  Future<UserCredential?> loginUser(
    AuthModel model,
    BuildContext context,
  ) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: model.email.toString().trim(),
        password: model.password.toString().trim(),
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: customText(
            text: e.message.toString(),
            fs: 14,
            color: Colors.white,
          ),
        ),
      );
    } catch (e) {
      log(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: customText(text: e.toString(), fs: 14, color: Colors.white),
        ),
      );
    }
    return null;
  }

  Future<UserCredential?> registerUser(AuthModel model) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: model.email.toString().trim(),
            password: model.password.toString().trim(),
          );
      return credential;
    } catch (e) {
      log(e.toString());
    }
    return null;
  }
}
