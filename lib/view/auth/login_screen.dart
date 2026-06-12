import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/auth_services.dart';
import 'package:auto_risk/model/auth_model.dart';
import 'package:auto_risk/view/auth/register_screen.dart';
import 'package:auto_risk/view/auth/splash_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtr = TextEditingController();

  final passwordCtr = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: 'tow',
                child: Image.asset('assets/images/tow.png', width: 150),
              ),
              // SizedBox(height: 20),
              sh(20),
              Text(
                "Sign In",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                'Hi, Welcome back, you’ve been missed',
                style: TextStyle(
                  color: Color.fromRGBO(74, 74, 74, 1),
                  fontSize: 14,
                ),
              ),
              sh(20),
              Flex(
                crossAxisAlignment: CrossAxisAlignment.start,
                direction: Axis.vertical,
                children: [
                  Text(
                    'Email',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: emailCtr,
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Color.fromRGBO(125, 125, 125, 1),
                      ),
                      filled: true,
                      fillColor: Color.fromRGBO(222, 222, 222, 1),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(222, 222, 222, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Password',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: passwordCtr,
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Color.fromRGBO(125, 125, 125, 1),
                      ),
                      filled: true,
                      fillColor: Color.fromRGBO(222, 222, 222, 1),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(222, 222, 222, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(
                        color: AppColors.primaryBlue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              InkWell(
                onTap: () async {
                  setState(() {
                    isLoading = true;
                  });
                  AuthModel model = AuthModel(
                    email: emailCtr.text.trim(),
                    password: passwordCtr.text.trim(),
                  );
                  final userCred = await AuthServices().loginUser(
                    model,
                    context,
                  );
                  if (userCred != null && userCred.user != null) {
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => AuthGate()),
                        (route) => false,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          elevation: 5,
                          backgroundColor: Colors.green,
                          content: customText(
                            text: 'Signed in successfully',
                            fs: 16,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }
                  }
                  setState(() {
                    isLoading = false;
                  });
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(35, 87, 217, 1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Sign In',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: 'Don\'t have an Account ?  '),
                      TextSpan(
                        text: 'Create Account',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
