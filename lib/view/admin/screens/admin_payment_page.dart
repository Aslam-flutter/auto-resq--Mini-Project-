import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/admin/screens/admin_profile_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class AdminPaymentPage extends StatefulWidget {
  const AdminPaymentPage({super.key});

  @override
  State<AdminPaymentPage> createState() => _AdminPaymentPageState();
}

class _AdminPaymentPageState extends State<AdminPaymentPage> {
  int isContainerSelected = 0;
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/AutoResQ.png', width: 130),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdminProfilePage(),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      radius: 26,
                      backgroundImage: NetworkImage(
                        'https://images.rawpixel.com/image_png_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDI0LTA5L3Jhd3BpeGVsX29mZmljZV8zMF9waG90b19vZl9tYW5faW5kaWFuX2FybXNfY3Jvc3NlZF9zZWxmLWNvbmZpZF8wMDgwMDBlNS00YjdiLTQ1N2UtYjA3Mi02NGMwOGIwMWQ2ZmEucG5n.png',
                      ),
                    ),
                  ),
                ],
              ),
              sh(6),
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
                          text: 'All',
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
                          text: 'Completed',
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
                        isContainerSelected = 2;
                      });
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isContainerSelected == 2
                            ? AppColors.primaryBlue
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isContainerSelected == 2
                              ? AppColors.primaryBlue
                              : Colors.grey,
                        ),
                      ),
                      child: Center(
                        child: customText(
                          text: 'Pending',
                          color: isContainerSelected == 2
                              ? Colors.white
                              : Colors.black,
                          fs: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sh(10),
              StreamBuilder(
                stream: isContainerSelected == 0
                    ? FirebaseFirestore.instance
                          .collection("requestDetails")
                          .snapshots()
                    : isContainerSelected == 1
                    ? FirebaseFirestore.instance
                          .collection("requestDetails")
                          .where("paid", isEqualTo: 1)
                          .snapshots()
                    : FirebaseFirestore.instance
                          .collection("requestDetails")
                          .where("paid", isEqualTo: 0)
                          .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Shimmer(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            /// Tabs
                            Row(
                              children: List.generate(
                                3,
                                (index) => Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// Cards
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 100,
                                              height: 15,
                                              color: Colors.white,
                                            ),

                                            const SizedBox(height: 10),

                                            Container(
                                              width: 180,
                                              height: 30,
                                              color: Colors.white,
                                            ),

                                            const SizedBox(height: 18),

                                            Container(
                                              width: 120,
                                              height: 15,
                                              color: Colors.white,
                                            ),

                                            const SizedBox(height: 10),

                                            Container(
                                              width: 180,
                                              height: 30,
                                              color: Colors.white,
                                            ),

                                            const SizedBox(height: 25),

                                            Container(
                                              width: 170,
                                              height: 22,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(width: 20),

                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Container(
                                            width: 80,
                                            height: 20,
                                            color: Colors.white,
                                          ),

                                          const SizedBox(height: 30),

                                          Container(
                                            width: 120,
                                            height: 35,
                                            color: Colors.white,
                                          ),

                                          const SizedBox(height: 30),

                                          Container(
                                            width: 120,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final paymentDetails = asyncSnapshot.data!.docs;
                  if (paymentDetails.isEmpty) {
                    return Center(
                      child: customText(text: "No Payment details"),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: paymentDetails.length,
                    itemBuilder: (context, index) {
                      final userName = paymentDetails[index]["name"];
                      final mechName = paymentDetails[index]["mechName"];
                      Timestamp timestamp = paymentDetails[index]["date"];
                      DateTime dateTime = timestamp.toDate();
                      final String formattedDate = DateFormat(
                        'MMMM d, yyyy',
                      ).format(dateTime);
                      final price = paymentDetails[index]["finalCost"] ?? 0.000;
                      final isPaid = paymentDetails[index]["paid"] ?? 0;
                      final services = paymentDetails[index]["issues"];
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 1500),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    customText(
                                      text: 'From (User)',
                                      fs: 12,
                                      color: const Color.fromRGBO(
                                        63,
                                        63,
                                        63,
                                        1,
                                      ),
                                    ),
                                    customText(
                                      text: userName,
                                      fs: 18,
                                      fw: FontWeight.bold,
                                    ),
                                    sh(6),

                                    customText(
                                      text: 'To (Mechanic)',
                                      fs: 12,
                                      color: const Color.fromRGBO(
                                        63,
                                        63,
                                        63,
                                        1,
                                      ),
                                    ),
                                    customText(
                                      text: mechName,
                                      fs: 18,
                                      fw: FontWeight.bold,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        isExpanded = !isExpanded;
                                        setState(() {});
                                      },
                                      child: Row(
                                        children: [
                                          customText(
                                            text: 'Service Requested',
                                            fs: 14,
                                            color: AppColors.primaryBlue,
                                          ),
                                          Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            color: AppColors.primaryBlue,
                                          ),
                                        ],
                                      ),
                                    ),
                                    isExpanded
                                        ? Column(
                                            children: [
                                              SizedBox(height: 10),
                                              Wrap(
                                                spacing: 6,
                                                runSpacing: 6,
                                                children: List.generate(
                                                  services.length,
                                                  (index) => Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 4,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade200,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      services[index]
                                                          .toString(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : SizedBox.shrink(),

                                    // SizedBox(
                                    //   width: double.infinity,
                                    //   child: Theme(
                                    //     data: Theme.of(context).copyWith(
                                    //       dividerColor: Colors.transparent,
                                    //     ),
                                    //     child: ExpansionTile(
                                    //       shape: const Border(),
                                    //       collapsedShape: const Border(),
                                    //       tilePadding: EdgeInsets.zero,
                                    //       childrenPadding: EdgeInsets.zero,
                                    //       visualDensity: VisualDensity.compact,
                                    //       title: customText(
                                    //         text: 'Service Requested',
                                    //         fs: 14,
                                    //         color: AppColors.primaryBlue,
                                    //       ),
                                    //       children: [

                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 12),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  customText(text: formattedDate, fs: 14),
                                  sh(10),

                                  customText(
                                    text: '₹$price/-',
                                    fs: 18,
                                    fw: FontWeight.bold,
                                  ),
                                  sh(10),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isPaid == 0
                                          ? AppColors.primaryRed
                                          : const Color.fromRGBO(
                                              18,
                                              139,
                                              40,
                                              1,
                                            ),
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: customText(
                                      text: isPaid == 0
                                          ? 'Pending'
                                          : 'Completed',
                                      color: Colors.white,
                                      fs: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 10),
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
