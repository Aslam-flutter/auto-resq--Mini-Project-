import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/view/admin/screens/request_accepting_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RequestApprovalPage extends StatelessWidget {
  RequestApprovalPage({
    super.key,
    this.name,
    this.email,
    this.number,
    this.workShopName,
    this.workShopAddress,
    this.experience,
    this.specializations,
    this.idProof,
    this.uid,
  });
  final String? name;
  final String? email;
  final String? number;
  final String? workShopName;
  final String? workShopAddress;
  final String? experience;
  final List<dynamic>? specializations;
  final String? idProof;
  final String? uid;

  final workShopNameCtr = TextEditingController();
  final workShopAddressCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    workShopAddressCtr.text = workShopAddress.toString();
    workShopNameCtr.text = workShopName.toString();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_back_ios, size: 20),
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
                  backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOuxrvcNMfGLh73uKP1QqYpKoCB0JLXiBMvA&s',
                  ),
                ),
                sw(10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: name.toString(),
                      fs: 22,
                      fw: FontWeight.bold,
                    ),
                    sh(4),
                    customText(text: email.toString(), fs: 14),
                    sh(4),
                    customText(text: number.toString()),
                  ],
                ),
              ],
            ),
            sh(14),
            customText(text: 'Workshop Name', fs: 16, fw: FontWeight.bold),
            sh(8),
            TextField(
              controller: workShopNameCtr,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textFieldtextGrey,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.textFieldColor,
                hint: customText(
                  text: 'John\'s Auto Repair',
                  fs: 14,
                  color: AppColors.textFieldtextGrey,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.textFieldColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.textFieldColor),
                ),
              ),
            ),
            sh(14),
            customText(text: 'Workshop Address', fs: 16, fw: FontWeight.bold),
            sh(8),
            TextField(
              controller: workShopAddressCtr,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textFieldtextGrey,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.textFieldColor,
                hint: customText(
                  text: '4517 Washington Ave. Manchester, Kentucky 39495',
                  fs: 14,
                  color: AppColors.textFieldtextGrey,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.textFieldColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.textFieldColor),
                ),
              ),
            ),
            sh(14),
            customText(text: 'Experience', fs: 16, fw: FontWeight.bold),
            sh(8),
            Container(
              height: 50,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.textFieldColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: customText(
                  text: experience.toString(),
                  color: AppColors.textFieldtextGrey,
                  fs: 14,
                ),
              ),
            ),
            sh(14),
            customText(text: 'Specializations', fs: 16, fw: FontWeight.bold),
            sh(8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(specializations!.length, (index) {
                return Container(
                  constraints: BoxConstraints(maxWidth: 140),
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey[400]!,
                        blurRadius: 2,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Text(
                    specializations![index].toString(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textFieldtextGrey,
                      fontSize: 14,
                    ),
                  ),
                );
              }),
            ),
            sh(14),
            customText(text: 'Id Proof', fs: 16, fw: FontWeight.bold),
            sh(8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10),
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.textFieldColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: customText(
                        text: idProof.toString(),
                        fs: 14,
                        color: AppColors.textFieldtextGrey,
                      ),
                    ),
                  ),
                ),
                sw(6),
                Container(
                  height: 52,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: customText(
                      text: 'View',
                      fs: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: SizedBox(
          height: 56,
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () async {
                    showCupertinoDialog(
                      context: context,
                      builder: (context) {
                        return CupertinoAlertDialog(
                          content: customText(
                            text: ' Reject account approval?',
                            fs: 18,
                            fw: FontWeight.bold,
                          ),
                          actions: [
                            CupertinoDialogAction(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: customText(
                                text: 'Cancel',
                                fs: 18,
                                color: Color.fromRGBO(207, 35, 25, 1),
                              ),
                            ),
                            CupertinoDialogAction(
                              onPressed: () async {
                                await CloudServices().rejectMechanics(
                                  uid.toString(),
                                );
                                showCupertinoDialog(
                                  context: context,
                                  builder: (context) {
                                    return CupertinoAlertDialog(
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(
                                            'assets/icons/Vector-icon.png',
                                            width: 50,
                                          ),
                                          sh(10),
                                          customText(
                                            text: 'Account Rejected',
                                            fs: 18,
                                            fw: FontWeight.bold,
                                            color: Color.fromRGBO(
                                              18,
                                              139,
                                              40,
                                              1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        CupertinoDialogAction(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    RequestacceptingPage(),
                                              ),
                                            );
                                          },
                                          child: customText(
                                            text: 'Back to requests',
                                            fs: 18,
                                            color: AppColors.primaryBlue,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: customText(
                                text: 'Reject',
                                fs: 18,
                                color: AppColors.primaryRed,
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: customText(
                        text: 'Reject',
                        fs: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              sw(10),
              Expanded(
                child: InkWell(
                  onTap: () {
                    showCupertinoDialog(
                      context: context,
                      builder: (context) {
                        return CupertinoAlertDialog(
                          content: customText(
                            text: ' Confirm account approval?',
                            fs: 18,
                            fw: FontWeight.bold,
                          ),
                          actions: [
                            CupertinoDialogAction(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: customText(
                                text: 'Cancel',
                                fs: 18,
                                color: Color.fromRGBO(207, 35, 25, 1),
                              ),
                            ),
                            CupertinoDialogAction(
                              onPressed: () async {
                                await CloudServices().acceptMechanics(
                                  uid.toString(),
                                );
                                Navigator.pop(context);
                                showCupertinoDialog(
                                  context: context,
                                  builder: (context) {
                                    return CupertinoAlertDialog(
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(
                                            'assets/icons/success_icon.png',
                                            width: 50,
                                            height: 50,
                                          ),
                                          sh(10),
                                          customText(
                                            text: 'Account Approved',
                                            fs: 18,
                                            fw: FontWeight.bold,
                                            color: Color.fromRGBO(
                                              18,
                                              139,
                                              40,
                                              1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        CupertinoDialogAction(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                            // Navigator.pushReplacement(
                                            //   context,
                                            //   MaterialPageRoute(
                                            //     builder: (context) =>
                                            //         RequestacceptingPage(),
                                            //   ),
                                            // );
                                          },
                                          child: customText(
                                            text: 'Back to requests',
                                            fs: 18,
                                            color: AppColors.primaryBlue,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: customText(
                                text: 'Confirm',
                                fs: 18,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: customText(
                        text: 'Accept',
                        fs: 16,
                        color: Colors.white,
                      ),
                    ),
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
