import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

import '../Services/NotificationServices.dart';


class DoctorBookingScreen extends StatefulWidget {
  const DoctorBookingScreen({Key? key}) : super(key: key);

  @override
  State<DoctorBookingScreen> createState() => _DoctorBookingScreenState();
}

class _DoctorBookingScreenState extends State<DoctorBookingScreen> {

  int selectedDateIndex = 2;
  String selectedTimeSlot = '09:00 AM';

   @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }


  final List<Map<String, String>> dates = [
    {'label': 'Today', 'number': '01'},
    {'label': 'Tomorrow', 'number': '02'},
    {'label': 'Wednesday', 'number': '03'},
    {'label': 'Thursday', 'number': '04'},
    {'label': 'Fri', 'number': '05'},
  ];

  final List<String> morningSlots = [
    '09:00 AM',
    '09:15 AM',
    '09:30 AM',
    '09:45 AM',
  ];
  final List<String> afternoonSlots = [
    '12:00 PM',
    '12:15 PM',
    '12:30 PM',
    '12:45 PM',
  ];
  final List<String> nightSlots = [
    '9:00 PM',
    '10:15 PM',
    '9:30 PM',
    '11:00 PM',
    '11:10 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            color: const Color(0xFF00008B),
            padding: const EdgeInsets.only(
              top: 50,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            child: Row(
              children: [
                Icon(Icons.arrow_back, color: Colors.white, size: 28),
                SizedBox(width: 20),
                Text('Select a Time Slot', style: AppTextStyle.appBarText),
              ],
            ),
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor Info Section
                    Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey[300],
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  'https://images.unsplash.com/photo-1594824476967-48c8b964273f?w=200',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.person, size: 50);
                                  },
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                width: 35,
                                height: 35,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF00008B),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.video_call,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -5,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF8B0000),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text(
                                    'oladoc',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dr. Attia Tabassum',
                                style: AppTextStyle.heading3,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Online Video Consultation',
                                style: AppTextStyle.hintText,
                              ),
                              const SizedBox(height: 8),
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF1a1a1a),
                                  ),
                                  children: [
                                    TextSpan(text: 'Fee: '),
                                    TextSpan(
                                      text: 'Rs. 1,500',
                                      style: AppTextStyle.heading3,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Date Selector
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: dates.length,
                        itemBuilder: (context, index) {
                          final isSelected = selectedDateIndex == index;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => selectedDateIndex = index),
                            child: Container(
                              width: 120,
                              margin: const EdgeInsets.only(right: 15),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFFFF8DC)
                                    : Colors.white,
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFFFFA500)
                                      : const Color(0xFFe0e0e0),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    dates[index]['label']!,
                                    style: AppTextStyle.heading2,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    dates[index]['number']!,
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? const Color(0xFFFFA500)
                                          : const Color(0xFF1a1a1a),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Morning Slots
                    Row(
                      children: [
                        Icon(
                          Icons.wb_sunny_outlined,
                          color: Color(0xFFFFA500),
                          size: 22,
                        ),
                        SizedBox(width: 8),
                        Text('Morning Slots', style: AppTextStyle.heading3),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: morningSlots
                          .map((slot) => _buildTimeSlot(slot))
                          .toList(),
                    ),

                    const SizedBox(height: 30),

                    // Afternoon Slots
                    Row(
                      children: [
                        Icon(
                          Icons.wb_sunny,
                          color: Color(0xFFFFA500),
                          size: 22,
                        ),
                        SizedBox(width: 8),
                        Text('Afternoon Slots', style: AppTextStyle.heading3),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: afternoonSlots
                          .map((slot) => _buildTimeSlot(slot))
                          .toList(),
                    ),

                    SizedBox(height: 30),
                    // night slot
                    Row(
                      children: [
                        Icon(
                          Icons.nights_stay_outlined,
                          color: AppColors.grey,
                          size: 22,
                        ),
                        SizedBox(width: 8),
                        Text('Night Slots', style: AppTextStyle.heading3),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: nightSlots
                          .map((slot) => _buildTimeSlot(slot))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 14),
                const SizedBox(width: 10),
                Text('Oct 03, $selectedTimeSlot', style: AppTextStyle.heading3),
              ],
            ),
          ),


          // Confirm Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  sendNotification("P5mieexhYNNUV9hwthWvTeaUguE2");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFA500),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child:  Text(
                  'Confirm Booking',
                  style: AppTextStyle.appBarText
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSlot(String slot) {
    final isSelected = selectedTimeSlot == slot;
    return GestureDetector(
      onTap: () => setState(() => selectedTimeSlot = slot),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF8DC) : Colors.white,
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFA500)
                : const Color(0xFFe0e0e0),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          slot,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? const Color(0xFFFFA500)
                : const Color(0xFF1a1a1a),
          ),
        ),
      ),
    );
  }
}
