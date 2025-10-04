import 'package:flutter/material.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';

class Suggestionorfeedback extends StatefulWidget {
  const Suggestionorfeedback({super.key});

  @override
  State<Suggestionorfeedback> createState() => _SuggestionorfeedbackState();
}

class _SuggestionorfeedbackState extends State<Suggestionorfeedback> {
  int? selectedEmoji;
  final TextEditingController feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("Feedback", style: AppTextStyle.heading3),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel", style: AppTextStyle.hintText),
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "How's You Experience on OlaDoc so far?",
                    style: AppTextStyle.heading3,
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _BuildCardEmoji(0, "😞", Colors.orange[300]!),
                      _BuildCardEmoji(1, "😐", Colors.orange[400]!),
                      _BuildCardEmoji(2, "😃", Colors.orange[600]!),
                    ],
                  ),
                  SizedBox(height: 60),
                  Text("Your feedback ", style: AppTextStyle.bodyHeading),
                  SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100]!,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey[100]!, width: 1),
                    ),
                    child: TextField(
                      controller: feedbackController,
                      maxLines: 6,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                        hintText:
                            "Any Suggestion or feedback about your experience on olaDoc",
                        hintStyle: AppTextStyle.hintText,
                      ),
                    ),
                  ),
                  SizedBox(height: 80),
                  Text("Keep Your Feedback Private"),
                  SizedBox(height: 1),
                ],
              ),
            ),
          ),
          Divider(),
          SizedBox(height: 12),
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed:
                  selectedEmoji == null || feedbackController.text.isEmpty
                  ? null
                  : () {
                      print('Selected Emoji: $selectedEmoji');
                      print('Feedback: ${feedbackController.text}');
                    },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(16),
                backgroundColor: AppColors.primaryBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              child: Text("Submit", style: AppTextStyle.appBarText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _BuildCardEmoji(int index, String emoji, Color EmogiColor) {
    final bool isSelected = selectedEmoji == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedEmoji = index;
        });
      },
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.grey,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey,
            width: 2,
          ),
        ),
        child: Center(child: Text(emoji, style: TextStyle(fontSize: 50))),
      ),
    );
  }
}
