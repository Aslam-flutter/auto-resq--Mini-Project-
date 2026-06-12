import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
// import 'package:auto_risk/core/services/cloud_services.dart';
// import 'package:auto_risk/model/edit_model.dart';
// import 'package:auto_risk/view/users/screens/profiel_page.dart/profile_page.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditMechanicDetails extends StatelessWidget {
  EditMechanicDetails({
    super.key,
    required this.name,
    required this.number,
    required this.email,
    required this.location,
  });
  final String name;
  final String number;
  final String email;
  final String location;

  final nameCtr = TextEditingController();
  final numberCtr = TextEditingController();
  final emailCtr = TextEditingController();
  final locationCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameCtr.text = name;
    numberCtr.text = number;
    emailCtr.text = email;
    locationCtr.text = location;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_back_ios),
                  sw(6),
                  customText(text: 'Back', fs: 14),
                ],
              ),
            ),
            sh(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(
                    'assets/images/profile_image.jpeg',
                  ),
                ),
                sw(24),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(text: name, fs: 22, fw: FontWeight.bold),
                    customText(text: email, fs: 14),
                  ],
                ),
              ],
            ),
            sh(16),
            customText(text: 'Name', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: nameCtr,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[300],
                hintText: 'Enter name',
                hintStyle: TextStyle(color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'Mobile Number', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: numberCtr,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[300],
                hintText: 'Enter mobile number',
                hintStyle: TextStyle(color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'E-Mail', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: emailCtr,
              readOnly: true,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[300],
                hintText: 'Enter email',
                hintStyle: TextStyle(color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'Location', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: locationCtr,
              maxLines: 3,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[300],
                hintText: 'Enter location',
                hintStyle: TextStyle(color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: MaterialButton(
          height: 50,
          minWidth: double.infinity,
          // padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          color: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          onPressed: () async {
            Navigator.pop(context);
            // final uid = FirebaseAuth.instance.currentUser!.uid;
            // EditModel model = EditModel(
            //   name: nameCtr.text,
            //   number: numberCtr.text,
            //   email: emailCtr.text,
            //   location: locationCtr.text,
            // );
            // await CloudServices().editUserDetails(model, uid);
            // if (context.mounted) {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (context) => ProfilePage()),
            //   );
            //   showDialog(
            //     context: context,
            //     barrierColor: Colors.black.withOpacity(0.2),
            //     builder: (context) {
            //       return BackdropFilter(
            //         filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            //         child: AlertDialog(
            //           content: Column(
            //             mainAxisSize: MainAxisSize.min,
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               Image.asset(
            //                 'assets/icons/success_icon.png',
            //                 width: 80,
            //               ),
            //               sh(10),
            //               customText(
            //                 text: 'Changes Saved Successfully',
            //                 fs: 18,
            //                 fw: FontWeight.bold,
            //                 color: Color.fromRGBO(18, 139, 40, 1),
            //               ),
            //             ],
            //           ),
            //         ),
            //       );
            //     },
            //   );
            // }
          },
          child: customText(
            text: 'Save',
            fs: 16,
            fw: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
