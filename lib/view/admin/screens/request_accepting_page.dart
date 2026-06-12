import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/admin/screens/request_approval_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RequestacceptingPage extends StatefulWidget {
  const RequestacceptingPage({super.key});

  @override
  State<RequestacceptingPage> createState() => _RequestacceptingPageState();
}

class _RequestacceptingPageState extends State<RequestacceptingPage> {
  int isContainerSelected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ,));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.arrow_back_ios, size: 20),
                    sw(4),
                    customText(text: 'Back', fs: 14),
                  ],
                ),
              ),
              sh(14),
              customText(
                text: 'Mechanic Requests',
                fs: 18,
                fw: FontWeight.bold,
              ),
              sh(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        isContainerSelected = 0;
                      });
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isContainerSelected == 0
                            ? AppColors.primaryBlue
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isContainerSelected == 0
                              ? AppColors.primaryBlue
                              : Colors.grey,
                        ),
                      ),
                      child: Center(
                        child: customText(
                          text: 'Pending',
                          color: isContainerSelected == 0
                              ? Colors.white
                              : Colors.black,
                          fs: 14,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        isContainerSelected = 1;
                      });
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isContainerSelected == 1
                            ? AppColors.primaryBlue
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isContainerSelected == 1
                              ? AppColors.primaryBlue
                              : Colors.grey,
                        ),
                      ),
                      child: Center(
                        child: customText(
                          text: 'Accepted',
                          color: isContainerSelected == 1
                              ? Colors.white
                              : Colors.black,
                          fs: 14,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        isContainerSelected = -1;
                      });
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isContainerSelected == -1
                            ? AppColors.primaryBlue
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isContainerSelected == -1
                              ? AppColors.primaryBlue
                              : Colors.grey,
                        ),
                      ),
                      child: Center(
                        child: customText(
                          text: 'Rejected',
                          color: isContainerSelected == -1
                              ? Colors.white
                              : Colors.black,
                          fs: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sh(12),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("mechanics")
                    .where("isAdminAccept", isEqualTo: isContainerSelected)
                    .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    Center(child: CircularProgressIndicator());
                  }
                  if (!asyncSnapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final mechanicDetails = asyncSnapshot.data!.docs;

                  if (mechanicDetails.isEmpty) {
                    return Center(
                      child: customText(text: 'No Mechanics Found'),
                    );
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final name = mechanicDetails[index]["name"];
                      final email = mechanicDetails[index]["email"];
                      final number = mechanicDetails[index]["number"];
                      final uid = mechanicDetails[index]["uid"];
                      final isAdminAccept =
                          mechanicDetails[index]["isAdminAccept"];
                      final workShopName =
                          mechanicDetails[index]["workShopName"];
                      final experience = mechanicDetails[index]["experience"];
                      final idProof = mechanicDetails[index]["idProof"];
                      final location =
                          mechanicDetails[index]["workShopAddress"];
                      final services =
                          mechanicDetails[index]["specailizations"]
                              as List<dynamic>;
                      Timestamp? timestamp =
                          mechanicDetails[index]["createdAt"];
                      if (timestamp == null) {
                        return const SizedBox();
                      }
                      DateTime dateTime = timestamp.toDate();
                      String formattedDate = DateFormat(
                        'MMMM d, yyyy',
                      ).format(dateTime);
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RequestApprovalPage(
                                name: name,
                                email: email,
                                number: number,
                                workShopName: workShopName,
                                workShopAddress: location,
                                experience: experience,
                                specializations: services,
                                idProof: idProof,
                                uid: uid,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey,
                                spreadRadius: 1.5,
                                blurRadius: 1.5,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png',
                                    width: 100,
                                  ),
                                ),
                                sw(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      customText(
                                        text: name,
                                        fs: 18,
                                        fw: FontWeight.bold,
                                      ),
                                      sh(4),
                                      customText(text: location, fs: 14),
                                      sh(4),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Request raised - ',
                                              style: TextStyle(fontSize: 14),
                                            ),
                                            TextSpan(
                                              text: formattedDate,
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      sh(4),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          customText(
                                            text:
                                                '${services.length}+ Services',
                                            fs: 14,
                                            color: AppColors.primaryBlue,
                                          ),
                                          isAdminAccept == 0
                                              ? Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Color.fromRGBO(
                                                      255,
                                                      149,
                                                      0,
                                                      1,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          50,
                                                        ),
                                                  ),
                                                  child: customText(
                                                    text: 'Pending',
                                                    color: Colors.white,
                                                  ),
                                                )
                                              : isAdminAccept == 1
                                              ? Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Color.fromRGBO(
                                                      18,
                                                      139,
                                                      40,
                                                      1,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          50,
                                                        ),
                                                  ),
                                                  child: customText(
                                                    text: 'Accepted',
                                                    color: Colors.white,
                                                  ),
                                                )
                                              : Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Color.fromRGBO(
                                                      207,
                                                      35,
                                                      25,
                                                      1,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          50,
                                                        ),
                                                  ),
                                                  child: customText(
                                                    text: 'Rejected',
                                                    color: Colors.white,
                                                  ),
                                                ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => sh(10),
                    itemCount: mechanicDetails.length,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
