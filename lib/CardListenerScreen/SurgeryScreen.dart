import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

import '../Colors/AppColors.dart';

class Surgeryscreen extends StatefulWidget {
  const Surgeryscreen({super.key});

  @override
  State<Surgeryscreen> createState() => _SurgeryscreenState();
}

class _SurgeryscreenState extends State<Surgeryscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Plan your surgeries',
          style: AppTextStyle.appBarText,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main promotional card
            Container(
              width: double.infinity,
              height: 240,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF8B4513),
                    Color(0xFF4B0082),
                    Color(0xFF000080),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: 20,
                    top: 20,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&h=150&fit=crop&crop=face',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Discounted booking with',
                          style: AppTextStyle.bodyText,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Leading Surgeons',
                          style: AppTextStyle.bodyText,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Anytime, Anywhere',
                          style: AppTextStyle.appBarText,
                        ),
                        SizedBox(height: 24),
                        // Search bar
                        Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Search for surgeries or Procedures',
                                    hintStyle: AppTextStyle.bodyText,
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.all(4),
                                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFA500),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Search',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 32),

            // Specializing text
            Text(
              'Specializing in surgical expertise\nfor over 50 health issues.',
              style: AppTextStyle.bodyHeading,
            ),

            SizedBox(height: 32),

            // Surgery categories - First row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSurgeryCategory(
                  icon: Icons.scatter_plot_outlined,
                  iconColor: Color(0xFFFFA500),
                  title: 'Liposuction',
                  backgroundColor: Color(0xFFFFF4E6),
                ),
                _buildSurgeryCategory(
                  icon: Icons.face_retouching_natural,
                  iconColor: Color(0xFFFF6B6B),
                  title: 'Rhinoplasty\n(Cosmetic Nose\nSurgery)',
                  backgroundColor: Color(0xFFFFF0F0),
                ),
                _buildSurgeryCategory(
                  icon: Icons.visibility,
                  iconColor: Color(0xFF4ECDC4),
                  title: 'LASIK Eye\nSurgery',
                  backgroundColor: Color(0xFFE8F8F7),
                ),
              ],
            ),

            SizedBox(height: 24),

            // Surgery categories - Second row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSurgeryCategory(
                  icon: Icons.person_outline,
                  iconColor: Color(0xFF9B59B6),
                  title: 'Hair Transplant',
                  backgroundColor: Color(0xFFF8F2FF),
                ),
                _buildSurgeryCategory(
                  icon: Icons.monitor_weight_outlined,
                  iconColor: Color(0xFFE91E63),
                  title: 'Bariatric\nSurgery',
                  backgroundColor: Color(0xFFFFF0F5),
                ),
                _buildSurgeryCategory(
                  icon: Icons.healing_outlined,
                  iconColor: Color(0xFF2196F3),
                  title: 'General\nSurgery',
                  backgroundColor: Color(0xFFE3F2FD),
                ),
              ],
            ),

            SizedBox(height: 40),

            // Book your Surgery button
            Container(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  // Handle book surgery action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1E3A8A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Book your Surgery',
                  style: AppTextStyle.appBarText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurgeryCategory({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Color backgroundColor,
  }) {
    return Container(
      width: 100,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 28,
            ),
          ),
          SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

