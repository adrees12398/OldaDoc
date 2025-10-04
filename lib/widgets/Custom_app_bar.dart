import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return SliverAppBar(
      pinned: true,
      expandedHeight: width * 0.3,
      backgroundColor: const Color(0xFF010066),
      iconTheme: const IconThemeData(color: Colors.white),

      title: Row(
        children: [
          const SizedBox(width: 10),
          Image.asset("assets/images/location.png", width: width * 0.06),
          const SizedBox(width: 10),

          // City info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Current City", style: AppTextStyle.appBarText),
              Text(
                "Lahore",
                style: GoogleFonts.lato(
                  fontSize: width * 0.03,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Spacer(),

          // Wallet info
          Image.asset("assets/images/wallet.png", width: width * 0.06),
          const SizedBox(width: 5),
          Text("Rs.00", style: AppTextStyle.appBarText),
        ],
      ),

      // Search bar
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(width * 0.15),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: 8,
          ),
          child: Container(
            height: width * 0.12,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: "Find Doctor, Specialties, Disease, Hospitals...",
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                ),
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
