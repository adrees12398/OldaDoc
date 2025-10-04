import 'package:flutter/material.dart';
import 'package:oladoc/CardListenerScreen/ConsultantOnlineScreen.dart';
import 'package:oladoc/CardListenerScreen/DiscountedScreen.dart';
import 'package:oladoc/CardListenerScreen/Laboratory_Text.dart';
import 'package:oladoc/CardListenerScreen/SurgeryScreen.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
import 'package:path/path.dart';

class ServiceCards extends StatelessWidget {
  final String channel;
  const ServiceCards({super.key,required this.channel});

  @override
  Widget build(BuildContext context) {

    final screenSize = MediaQuery.of(context).size;

    final List<Map<String, String>> services = [
      {"title": "Consult Online Now", "image": "assets/images/online_consultant.png"},
      {"title": "In-Clinic Appointment", "image": "assets/images/cliniccheck.png"},
      {"title": "Laboratory Tests", "image": "assets/images/Tests.png"},
      {"title": "Procedure & Surgeries", "image": "assets/images/Sugries.png"},
      {"title": "Discounted Medicines", "image": "assets/images/Discount.png"},
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                _buildRow(services.sublist(0, 2), screenSize,context),
                const SizedBox(height: 10),
                _buildRow(services.sublist(2), screenSize,context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<Map<String, String>> items, Size screenSize, BuildContext context) {
    return Row(
      children: items
          .asMap()
          .entries
          .map((entry) {
        int index = entry.key;
        Map<String, String> item = entry.value;
        return Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              // Example: Navigate to a screen
              if (item['title'] == "In-Clinic Appointment") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConsultandInClinic(channel: channel,), // Your target screen
                  ),
                );
              }else if(item['title'] == "Consult Online Now"){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConsultandInClinic(channel: channel), // Your target screen
                  ),
                );
              }
              else if(item['title'] == "Laboratory Tests"){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LaboratoryText(), // Your target screen
                  ),
                );
              }
              else if(item['title'] == "Procedure & Surgeries"){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Surgeryscreen(), // Your target screen
                  ),
                );
              }
              else if(item['title'] == "Discounted Medicines"){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Discountedscreen(), // Your target screen
                  ),
                );
              }
              else {
                print("Tapped on: ${item['title']}");
              }
            },
            child: _buildCard(
              item["title"]!,
              item["image"]!,
              screenSize,
            ),
          ),
        );
      })
          .toList(),
    );
  }
  Widget _buildCard(String title, String imagePath, Size screenSize) {
    const borderRadius = BorderRadius.all(Radius.circular(16));
    final List<Color> cardColors = [
      Colors.blue[50]!,
      Colors.green[50]!,
      Colors.orange[50]!,
      Colors.purple[50]!,
      Colors.red[50]!,
      Colors.teal[50]!,
    ];
    final color = cardColors[(title.length + imagePath.length) % cardColors.length];
    return Card(
      elevation: 3,
      shape: const RoundedRectangleBorder(borderRadius: borderRadius),
      child: SizedBox(
        height: screenSize.height * 0.22, // ✅ ~22% height
        child: Column(
          children: [
            Expanded(
              flex: 7,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                padding: EdgeInsets.all(screenSize.width * 0.02),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.02),
                child: Text(
                  title,
                  style: AppTextStyle.serviceCardText,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
