import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/CardListenerScreen/SpecilistScreen.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

import '../Colors/AppColors.dart';

class ConsultandInClinic extends StatefulWidget {
  final  String channel;
  const ConsultandInClinic({super.key, required this.channel});

  @override
  State<ConsultandInClinic> createState() => _ConsultandInClinicState();
}

class _ConsultandInClinicState extends State<ConsultandInClinic> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryBlue,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF1A237E), // Deep blue background
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Bar
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current city',
                              style: AppTextStyle.appBarText,
                            ),
                            Text(
                              'Lahore',
                              style: AppTextStyle.appBarText,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Find Doctors, Specialties, Disease and Hospit...',
                        hintStyle: AppTextStyle.hintText,
                        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content Section
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Recent Searches
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Recent searches',
                            style: AppTextStyle.bodyHeading,
                          ),
                          TextButton(
                            onPressed: () {},
                            child:  Text(
                              'Clear all',
                              style: AppTextStyle.heading3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Recent Search Item
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.pink[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Icon(
                                Icons.local_hospital,
                                color: Colors.pink[300],
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                             Text(
                              'Urologist',
                              style: AppTextStyle.heading3,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Search by Specialty
                      Text(
                        'Search by specialty',
                        style: AppTextStyle.heading3,
                      ),
                      const SizedBox(height: 15),
                      // Specialty Grid
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        childAspectRatio: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 15,
                        children: [
                          _buildSpecialtyItem(
                              'Skin Specialist',
                              Icons.face,
                              Colors.orange[100]!,
                              Colors.orange,
                              context
                          ),
                          _buildSpecialtyItem(
                              'Gynecologist',
                              Icons.woman,
                              Colors.blue[100]!,
                              Colors.blue,
                              context
                          ),
                          _buildSpecialtyItem(
                              'Urologist',
                              Icons.local_hospital,
                              Colors.pink[100]!,
                              Colors.pink,
                              context
                          ),
                          _buildSpecialtyItem(
                              'Child Specialist',
                              Icons.child_care,
                              Colors.amber[100]!,
                              Colors.amber[700],
                              context

                          ),
                          _buildSpecialtyItem(
                              'Orthopedic Surgeon',
                              Icons.healing,
                              Colors.orange[100]!,
                              Colors.orange,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Consultant Physician',
                              Icons.medical_services,
                              Colors.teal[100]!,
                              Colors.teal,
                              context

                          ),
                          _buildSpecialtyItem(
                              'ENT Specialist',
                              Icons.hearing,
                              Colors.pink[100]!,
                              Colors.pink,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Neurologist',
                              Icons.psychology,
                              Colors.red[100]!,
                              Colors.red,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Eye Specialist',
                              Icons.visibility,
                              Colors.blue[100]!,
                              Colors.blue,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Psychiatrist',
                              Icons.psychology_alt,
                              Colors.orange[100]!,
                              Colors.orange,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Dentist',
                              Icons.psychology_alt,
                              Colors.grey[200]!,
                              Colors.grey[600],
                              context

                          ),
                          _buildSpecialtyItem(
                              'Gastroenterologist',
                              Icons.food_bank,
                              Colors.orange[100]!,
                              Colors.orange,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Heart Specialist',
                              Icons.favorite,
                              Colors.red[100]!,
                              Colors.red,
                              context

                          ),
                          _buildSpecialtyItem(
                              'Pulmonologist',
                              Icons.air,
                              Colors.red[100]!,
                              Colors.red,
                              context

                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialtyItem(String title,
      IconData icon,
      Color backgroundColor,
      Color? iconColor,
      BuildContext context, // context pass karo
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        // Navigate to Specilistscreen aur title bhejo
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Specilistscreen(specialtyTitle: title,Channel: widget.channel,),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: AppTextStyle.heading3,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
