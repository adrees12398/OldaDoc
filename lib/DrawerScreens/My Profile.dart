import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
// import 'package:oladoc/DrawerScreens/AddedProfiles.dart';
import '../widgets/CustomAppBartitle.dart';
import 'addNewProfile.dart';
class myProfile extends StatefulWidget {
  const myProfile({super.key});
  @override
  State<myProfile> createState() => _myProfileState();
}
class _myProfileState extends State<myProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppColors.primaryBlue,
          statusBarIconBrightness: Brightness.light,
        ),
        title: Customappbartitle(title: "My Profile",
        subtitle: "Add my new Profile",
          OnSubtitle: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => Addnewprofile()));
          },
        ),

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/copy.png",
              width: 100,
              color: AppColors.primaryBlue,
            ),
            Text("No Result Found", style: AppTextStyle.bodyHeading),
          ],
        ),
      ),
    );
  }
}
