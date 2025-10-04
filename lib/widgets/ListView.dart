import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class ListViewApp extends StatefulWidget {
  const ListViewApp({super.key});

  @override
  State<ListViewApp> createState() => _ListViewAppState();
}

class _ListViewAppState extends State<ListViewApp> {
  int selectItem = 0;

  final List<String> categories = [
    "All",
    "Beauty Skin and Care",
    "Brain and Spine",
    "SpinelCourt",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final bool isSelected = selectItem == index;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3.0),
            child: ChoiceChip(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              label: Text(
                categories[index],
                style: AppTextStyle.heading3.copyWith(
                  color: isSelected
                      ? Colors.white
                      : Colors.black,
                ),
              ),
              selected: isSelected,
              selectedColor: AppColors.primaryBlue,
              showCheckmark: false,
              backgroundColor: AppColors.heathZone,
              onSelected: (bool selected) {
                setState(() {
                  selectItem = index;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
