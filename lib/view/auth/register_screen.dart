import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/auth_services.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/model/auth_model.dart';
import 'package:auto_risk/view/admin/screens/admin_mainscreen.dart';
import 'package:auto_risk/view/auth/login_screen.dart';
import 'package:auto_risk/view/mechanics/screens/create_mechanic_details.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameCtr = TextEditingController();

  final numberCtr = TextEditingController();

  final emailCtr = TextEditingController();

  final passwordCtr = TextEditingController();

  final corfirmPasswordCtr = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  String selectedRole = 'Select Role';

  List<String> roles = ['Select Role', 'User', 'Mechanic', 'Admin'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Create Account",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  sh(10),
                  Text(
                    'Fill your information below or registerwith your social account',
                    textAlign: TextAlign.center,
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
                        'Role',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(222, 222, 222, 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: DropdownButtonFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                            ),
                            initialValue: 'Select Role',
                            value: selectedRole,
                            items: roles.map((e) {
                              return DropdownMenuItem(value: e, child: Text(e));
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedRole = value!;
                              });
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        'Name',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: nameCtr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your name';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Enter your Full name',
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
                        'Mobile Number',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: numberCtr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your Number';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.numberWithOptions(),
                        decoration: InputDecoration(
                          hintText: 'Enter your number',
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
                        'E-Mail',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: emailCtr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your Email';
                          } else if (!value.contains('@')) {
                            return 'Enter valid Email';
                          }
                          return null;
                        },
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
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: passwordCtr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your password';
                          } else if (value.length < 6) {
                            return 'Enter valid password';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Create your password',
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
                        'Corfirm Password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: corfirmPasswordCtr,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your Email';
                          } else if (value != passwordCtr.text) {
                            return 'Password does not match';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Corfirm your Password',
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
                    ],
                  ),
                  SizedBox(height: 30),
                  InkWell(
                    onTap: () async {
                      setState(() {
                        isLoading = true;
                      });
                      if (formKey.currentState!.validate()) {
                        AuthModel model = AuthModel(
                          name: nameCtr.text.trim(),
                          number: numberCtr.text.trim(),
                          email: emailCtr.text.trim(),
                          location: '',
                          password: passwordCtr.text.trim(),
                          // uid: FirebaseAuth.instance.currentUser!.uid,
                        );
                        final userCred = await AuthServices().registerUser(
                          model,
                        );
                        // await CloudServices().authCloudServices(
                        //   model,
                        //   FirebaseAuth.instance.currentUser!.uid,
                        // );
                        if (userCred != null && userCred.user != null) {
                          model.uid = FirebaseAuth.instance.currentUser!.uid;

                          if (selectedRole == "User") {
                            await CloudServices().addUserDetails(
                              model,
                              FirebaseAuth.instance.currentUser!.uid,
                            );
                            if (context.mounted) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                                (route) => false,
                              );
                            }
                          } else if (selectedRole == "Mechanic") {
                            await CloudServices().addMechanicDetails(
                              model,
                              model.uid.toString(),
                            );
                            if (context.mounted) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CreateMechanicDetails(),
                                ),
                                (route) => false,
                              );
                            }
                          } else if (selectedRole == "Admin") {
                            await CloudServices().addAdminDetails(
                              model,
                              model.uid.toString(),
                            );
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AdminMainscreen(),
                              ),
                              (route) => false,
                            );
                          }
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
                                'Create Account ',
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
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: 'Already have account?  '),
                        TextSpan(
                          text: 'Login',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
