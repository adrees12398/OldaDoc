import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class CheckBoxExample extends StatefulWidget {
  @override
  _CheckBoxExampleState createState() => _CheckBoxExampleState();
}

class _CheckBoxExampleState extends State<CheckBoxExample> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
             children: [
               Checkbox(
                 value: isChecked,
                 onChanged: (value) {
                   setState(() {
                     isChecked = value ?? false;
                   });
                 },
               ),
               const SizedBox(width: 4),
               Text("Remember Me",style: AppTextStyle.hintText),
             ],
            ),
            Text("Forget Password?",style: AppTextStyle.bodyText),
          ],
        ),
    );
  }
}
