import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class Appointment extends StatefulWidget {
  const Appointment({super.key});

  @override
  State<Appointment> createState() => _AppointmentState();
}

class _AppointmentState extends State<Appointment> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryBlue,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                height: 60,
                width: double.infinity,
                color: AppColors.white,
                child: Center(
                  child: Text(
                    "My Appointment",
                    style: AppTextStyle.heading3,
                    selectionColor: AppColors.primaryBlue,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Image.asset(
                "assets/images/appoint.gif",
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: 10),
              Text("You have no upcomming appointments",style: AppTextStyle.subscriptionPlanCardBody,)
            ],
          ),
        ),
      ),
    );
  }
}
