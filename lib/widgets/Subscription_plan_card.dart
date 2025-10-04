import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Card(
          elevation: 6,
          margin: EdgeInsets.zero,
          color: const Color(0xFFFEF2E2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(screenWidth * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ Header Card
                Container(
                  margin: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
                  height: screenHeight * 0.06, // responsive height
                  child: Card(
                    elevation: 3,
                    margin: EdgeInsets.zero,
                    color: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 8),
                        const Icon(Icons.verified, color: Colors.green),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Got a Health Subscription Plan?",
                            style: AppTextStyle.subscriptionPlanCard
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ✅ Image + Text list
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/bulle.png",
                      height: screenHeight * 0.12, // responsive height
                      width: screenWidth * 0.12, // responsive width
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 6),

                    // ✅ Text column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildText("Free video consultations with top doctors", screenWidth),
                          _buildText("Get medicines delivered at your doorstep", screenWidth),
                          _buildText("Save up to 50% on lab tests", screenWidth),
                          _buildText("24/7 doctor support available", screenWidth),
                        ],
                      ),
                    ),
                  ],
                ),

                // ✅ Button
                Container(
                  margin: EdgeInsets.only(top: screenHeight * 0.02),
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo[900],
                      padding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.018,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Connect Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.04, // responsive font
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ✅ Reusable text builder for bullets
  Widget _buildText(String text, double screenWidth) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: AppTextStyle.subscriptionPlanCardBody,
      ),
    );
  }
}
