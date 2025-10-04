import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
import 'package:oladoc/widgets/RadioButtonSelector.dart';

class Addnewprofile extends StatefulWidget {
  final name = TextEditingController();
  final phoneNo = TextEditingController();
  final age = TextEditingController();
  Addnewprofile({super.key});

  @override
  State<Addnewprofile> createState() => _AddnewprofileState();
}

class _AddnewprofileState extends State<Addnewprofile> {

  String? selectedValue; // Nullable banaen
  List<String> items = ['Mother', 'Father', 'Spouse', 'Daughter','Son','other'];
  bool IsSwitched = false;
  String value = "Male";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppColors.primaryBlue,
          statusBarIconBrightness: Brightness.light,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Add New Profile", style: AppTextStyle.heading3)],
        ),
      ),
      body: SingleChildScrollView(
       child:  Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Name", style: AppTextStyle.heading3),
              SizedBox(height: 10),
              InputField(widget.name, hint: "Name"),
              SizedBox(height: 10),
              Text("Relationship", style: AppTextStyle.heading3),
              SizedBox(height: 10),
              DropdownMenu(),
              SizedBox(height: 10),
              Text("Phone No", style: AppTextStyle.heading3),
              SizedBox(height: 10),
              InputField(widget.phoneNo, hint: "Phone No"),
              SizedBox(height: 10),
              Text("Age in years", style: AppTextStyle.heading3),
              SizedBox(height: 10),
              InputField(widget.age, hint: "Age in heart"),
              SizedBox(height: 10),
              Text("Gender",style: AppTextStyle.hintText),
              SizedBox(height: 10),
              GenderSelector(),
              SizedBox(height: 18),
              elevatedButtton()
            ],
          ),
        ),
      ),
    );
  }

  Widget InputField(TextEditingController controller, {required String hint}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyle.hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: AppColors.grey),
        ),
      ),
    );
  }

  Widget DropdownMenu() {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      hint: Text("Select Relationship", style: AppTextStyle.hintText),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          selectedValue = newValue;
        });
      },
    );
  }
  Widget elevatedButtton(){
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
          onPressed: (){},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))
          ),
          child: Text("Add Profile",style: AppTextStyle.appBarText,)
      ),
    );
  }
}