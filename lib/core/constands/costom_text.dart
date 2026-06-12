import 'package:flutter/material.dart';

Widget customText({
  required String text,
  Color? color = Colors.black,
  double? fs = 13,
  FontWeight fw = FontWeight.normal,
}) {
  return Text(
    // overflow: TextOverflow.ellipsis,
    text.toString(),
    style: TextStyle(color: color, fontSize: fs, fontWeight: fw),
  );
}
