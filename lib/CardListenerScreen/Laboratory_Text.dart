import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class LaboratoryText extends StatefulWidget {
  const LaboratoryText({super.key});

  @override
  State<LaboratoryText> createState() => _LaboratoryTextState();
}

class _LaboratoryTextState extends State<LaboratoryText> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: AppColors.primaryBlue,
            statusBarBrightness: Brightness.light,
          ),

    child: Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: Colors.white,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  ),
                  Expanded(
                    child: Text(
                      'Available Labs',
                      style: AppTextStyle.heading2,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.primaryBlue,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Lahore',
                        style: AppTextStyle.bodyText
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Content Section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose your lab',
                      style: AppTextStyle.heading2,
                    ),
                    const SizedBox(height: 20),
                    // Lab Cards
                    _buildLabCard(
                      'Islamabad Diagnostic Center (IDC)',
                      '20% off',
                      'Home sample collection available',
                      Colors.red,
                      'IDC',
                    ),
                    const SizedBox(height: 16),
                    _buildLabCard(
                      'Chughtai Lab',
                      'upto 25% off',
                      'Home sample collection available',
                      Colors.blue[800]!,
                      'CHUGHTAI LAB',
                    ),
                    const SizedBox(height: 16),
                    _buildLabCard(
                      'Al-Nasar Lab',
                      '20% off',
                      'Home sample collection available',
                      Colors.blue,
                      'AL-NASAR LAB',
                    ),
                    const SizedBox(height: 16),
                    _buildLabCard(
                      'Dr. Essa Lab',
                      '20% off',
                      'Home sample collection available',
                      Colors.blue[700]!,
                      'Dr. Essa Laboratory',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildLabCard(String name, String discount, String service, Color logoColor, String logoText) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Lab Logo
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(35),
              border: Border.all(color: Colors.grey[200]!, width: 2),
            ),
            child: Center(
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: logoColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    _getLogoInitials(logoText),
                    style: AppTextStyle.getLogoInitials,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Lab Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyle.heading3,
                ),
                const SizedBox(height: 6),
                // Discount Row
                Row(
                  children: [
                    Container(
                      width: 16,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.local_offer,
                        color: Colors.white,
                        size: 10,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      discount,
                      style: AppTextStyle.heading3,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Home Collection Row
                Row(
                  children: [
                    Icon(
                      Icons.home,
                      color: Colors.grey[600],
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        service,
                        style: AppTextStyle.heading3,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getLogoInitials(String logoText) {
    switch (logoText) {
      case 'IDC':
        return 'IDC';
      case 'CHUGHTAI LAB':
        return 'CHUGHTAI\nLAB\nDIAGNOSTIC SERVICES';
      case 'AL-NASAR LAB':
        return 'AL-NASAR LAB\nDIAGNOSTIC CENTRE';
      case 'Dr. Essa Laboratory':
        return 'Dr. Essa Laboratory\nDIAGNOSTIC CENTRE';
      default:
        return logoText;
    }
  }
}
