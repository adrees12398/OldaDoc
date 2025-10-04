import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class SpecializationsGrid extends StatelessWidget {
  const SpecializationsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    const double cardElevation = 4;
    const double cardRadius = 16;
    const double outerPadding = 10;
    const double innerPadding = 8;

    // ✅ Specializations list (easy to extend later)
    final List<Map<String, String>> specializations = [
      {"title": "Skin Specialist", "image": "assets/images/skin.png"},
      {"title": "Gynecologist", "image": "assets/images/gyno.png"},
      {"title": "Urologist", "image": "assets/images/Urolo.png"},
      {"title": "Child Specialist", "image": "assets/images/child.png"},
      {"title": "Orthopedic Surgeon", "image": "assets/images/skin.png"},
      {"title": "Consultant Physician", "image": "assets/images/consultant.png"},
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(outerPadding),
        child: Card(
          elevation: cardElevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.all(innerPadding),
            child: Column(
              children: [
                // ✅ Title
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    child: Text(
                      "I am looking for",
                      style: AppTextStyle.specializationsGridHeading,
                    ),
                  ),
                ),

                // ✅ Grid (Responsive & Dynamic)
                GridView.builder(
                  itemCount: specializations.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: size.width < 400 ? 3 : 4, // responsive columns
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(5),
                  itemBuilder: (context, index) {
                    final item = specializations[index];
                    return _buildCircularOption(item["title"]!, item["image"]!, size.width);
                  },
                ),

                const SizedBox(height: 10),

                // ✅ Button
                ElevatedButton(
                  onPressed: () {
                    debugPrint("All Specializations tapped");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEFF0F2),
                    foregroundColor: const Color(0xFF343162),
                    fixedSize: Size(size.width * 0.8, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "All Specializations",
                    style: AppTextStyle.specializationsGridHeading,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCircularOption(String title, String imagePath, double screenWidth) {
    return SizedBox(
      width: 140,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: screenWidth * 0.08,
            backgroundImage: AssetImage(imagePath),
            backgroundColor: const Color(0xFFC4D6E3),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.specializationsGrid,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
