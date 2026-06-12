import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:flutter/material.dart';

Widget customContainer({
  required String image,
  required String text,
  bool isIcon = true,
  Function()? onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(color: Colors.grey[400]!),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 34),
          sw(20),
          customText(text: text, fs: 16),
          Spacer(),
          isIcon ? Icon(Icons.arrow_forward_ios, size: 20) : SizedBox(),
        ],
      ),
    ),
  );
}
