import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class Customappbartitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback OnSubtitle;

  const Customappbartitle({super.key, required this.title, this.subtitle , required VoidCallback OnSubtitle}) : OnSubtitle = OnSubtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 40),
        Text(title, style: AppTextStyle.heading3),

        InkWell(
          onTap: OnSubtitle,
          child: Text(subtitle!, style: AppTextStyle.bodyHeading),
        ),
      ],
    );
  }
}
