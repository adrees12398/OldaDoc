import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class SpecializedHealthCard extends StatelessWidget {
  const SpecializedHealthCard({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    const double cardElevation = 4;
    const double outerPadding = 10;
    const double innerPadding = 8;
    const borderRadius = BorderRadius.all(Radius.circular(16));

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(outerPadding),
        child: Card(
          elevation: cardElevation,
          shape: const RoundedRectangleBorder(borderRadius: borderRadius),
          child: SizedBox(
            height: size.height * 0.28, // ~28% of screen height
            child: Padding(
              padding: const EdgeInsets.all(innerPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Title
                  Text(
                    "Get Specialized health care",
                    style: AppTextStyle.specializedHealthCard,
                  ),
                  const SizedBox(height: 10),

                  // ✅ Inner Card
                  Expanded(
                    child: Card(
                      elevation: cardElevation,
                      color: AppColors.white,
                      shape: const RoundedRectangleBorder(borderRadius: borderRadius),
                      child: Padding(
                        padding: const EdgeInsets.all(innerPadding),
                        child: _SpecializedContent(size: size),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecializedContent extends StatelessWidget {
  final Size size;
  const _SpecializedContent({required this.size});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ✅ Text side
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Haleon Oral Health Care",
                style: AppTextStyle.specializedHealthCard,
              ),
              const SizedBox(height: 6),
              Text(
                "Your ultimate guide to Oral health",
                style: AppTextStyle.specializedHealthCardBody,
              ),
            ],
          ),
        ),

        // ✅ Image side
        Image.asset(
          "assets/images/sensodyne.png",
          width: size.width * 0.18,
          height: size.height * 0.1,
          fit: BoxFit.contain,
        ),
      ],
    );
  }
}
