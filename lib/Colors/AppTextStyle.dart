import 'package:flutter/material.dart';     // ✅ yeh use karo
import 'package:google_fonts/google_fonts.dart';
import 'AppColors.dart';

class AppTextStyle {
  static TextStyle heading1 = GoogleFonts.lato(
    fontWeight: FontWeight.bold,
    fontSize: 32,
    color: AppColors.black,
  );
  static TextStyle heading2 = GoogleFonts.lato(
    fontWeight: FontWeight.w600,
    fontSize: 18,
    color: AppColors.black,
  );
  static TextStyle bodyText = GoogleFonts.lato(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle heading3 = GoogleFonts.lato(
    fontWeight: FontWeight.bold,
    fontSize: 14,
    color: AppColors.black,
  );
  static TextStyle loginTitle = GoogleFonts.lato(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.black87,
    letterSpacing: 1.2,
  );
  static TextStyle hintText = GoogleFonts.lato(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: AppColors.grey,
  );
  static TextStyle buttonHeading = GoogleFonts.lato(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: AppColors.white,
  );
  static TextStyle bodyHeading = GoogleFonts.lato(
    fontSize: 11,
    fontWeight: FontWeight.bold,

  );
  static TextStyle appBarText = GoogleFonts.lato(
    fontWeight: FontWeight.bold,
    fontSize: 14,
    color: AppColors.white,
  );
  static TextStyle serviceCardText = GoogleFonts.lato(
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle specializedHealthCardBody = GoogleFonts.lato(
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle specializedHealthCard = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlue,
  );
  static TextStyle  specializationsGrid = GoogleFonts.lato(
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle  specializationsGridHeading = GoogleFonts.lato(
    fontSize: 14,
    color: AppColors.primaryBlue,
  );
  static TextStyle  specializationsGridBody = GoogleFonts.lato(
    fontSize: 6,
    color: AppColors.black,
  );
  static TextStyle  latestHealthZoneBody = GoogleFonts.lato(
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle  latestHealthZone = GoogleFonts.lato(
    fontSize: 14,
    color: AppColors.black,
  );
  static TextStyle  subscriptionPlanCardBody = GoogleFonts.lato(
    fontSize: 12,
    color: AppColors.black,
  );
  static TextStyle  subscriptionPlanCard = GoogleFonts.lato(
    fontSize: 14,
    color: AppColors.black,
  );
  static TextStyle  alertdailoge = GoogleFonts.lato(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlue,
  );
  static TextStyle  alertdailogebody = GoogleFonts.lato(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlue,
  );
  static TextStyle  getLogoInitials = GoogleFonts.lato(
    fontSize: 8,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlue,
  );
}
