import 'dart:async';

import 'package:auto_risk/view/admin/screens/admin_mainscreen.dart';
import 'package:auto_risk/view/auth/login_screen.dart';
import 'package:auto_risk/view/mechanics/screens/create_mechanic_details.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_mainscreen.dart';
import 'package:auto_risk/view/user/screens/user_main_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(Duration(milliseconds: 2000), () {
      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return SplashScreen2();
          },
          transitionDuration: Duration(seconds: 2),
        ),
        (route) => false,
      );
    });
    return Scaffold(
      body: Center(
        child: Hero(
          tag: 'tow',
          child: Image.asset('assets/images/tow.png', width: 180),
        ),
      ),
    );
  }
}

class SplashScreen2 extends StatelessWidget {
  const SplashScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(Duration(milliseconds: 2000), () {
      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return AuthGate();
          },
          transitionDuration: Duration(seconds: 2),
        ),
        (route) => false,
      );
    });
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'tow',
              child: Image.asset('assets/images/tow.png', width: 80),
            ),
            SizedBox(width: 15),
            Image.asset('assets/images/AutoResQ.png', width: 250),
          ],
        ),
      ),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  Future<Widget> roleBasedLogin() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return LoginScreen();
    }

    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (userDoc.exists) {
      return UserMainScreen();
    }

    final mechDoc = await FirebaseFirestore.instance
        .collection('mechanics')
        .doc(user.uid)
        .get();

    if (mechDoc.exists) {
      if (mechDoc["isDetailsCompleted"] == 0) {
        return CreateMechanicDetails();
      }

      if (mechDoc["isAdminAccept"] == 0) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Your Request is under review')));
      } else if (mechDoc["isAdminAccept"] == 1) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => MechanicMainscreen()),
          (route) => false,
        );
      }
    }

    final adminDoc = await FirebaseFirestore.instance
        .collection('admin')
        .doc(user.uid)
        .get();

    if (adminDoc.exists) {
      return AdminMainscreen();
    }

    return LoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: roleBasedLogin().asStream(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData) {
          return snapshot.data!;
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
