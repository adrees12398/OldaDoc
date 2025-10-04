import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class Records extends StatefulWidget {
  const Records({super.key});

  @override
  State<Records> createState() => _RecordsState();
}

class _RecordsState extends State<Records> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryBlue,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              color: AppColors.white,
              height: 60,
              width: double.infinity,
              child: Center(
                child: Text("Medical Records", style: AppTextStyle.heading3),
              ),
            ),
            SizedBox(height: 10),
            Image.asset("assets/images/record.gif", width: double.infinity,height: 250),
            SizedBox(height: 5),
            Text("All Your medical records in one place",style: AppTextStyle.heading3
            ),
            SizedBox(height: 10),
             Container(
                 margin: EdgeInsets.only(left: 15,top: 10),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     Image.asset("assets/images/checkmark.png",width: 20,color: AppColors.primaryBlue),
                     SizedBox(width: 10),
                     Text("Never lose your medical records",style: AppTextStyle.subscriptionPlanCardBody),
                   ],
                 ),
               ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(left: 15,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/checkmark.png",width: 20,color: AppColors.primaryBlue,),
                  SizedBox(width: 8),
                  Text("Never lose your medical records",style: AppTextStyle.subscriptionPlanCardBody),
                ],
              ),
            ),
            SizedBox(height: 8),
            Container(
              margin: EdgeInsets.only(left: 15,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/checkmark.png",width: 20,color: AppColors.primaryBlue),
                  SizedBox(width: 10),
                  Text("Never lose your medical records",style: AppTextStyle.subscriptionPlanCardBody),
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
            ), child: Text("Add medical Records", style: AppTextStyle.buttonHeading,),)

          ],
        ),
      ),
    );
  }
}
