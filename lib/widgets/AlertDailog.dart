import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class MyAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;

  const MyAlertDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        // ✅ Rounded Corners
      ),
      title: Text(title,style: AppTextStyle.alertdailoge,),
      content: Text(message,style: AppTextStyle.alertdailogebody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child:  Text("Cancel",style: AppTextStyle.alertdailoge,),
        ),
        ElevatedButton(
          onPressed: () {
            onConfirm();   // ✅ confirm ka callback
            Navigator.pop(context);
          },
          child:  Text("OK",style: AppTextStyle.heading3,),
        ),
      ],
    );
  }
}
