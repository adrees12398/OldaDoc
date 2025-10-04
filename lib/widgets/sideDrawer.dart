import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oladoc/Authentication/Login.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
import 'package:oladoc/DrawerScreens/FeedBackScreen.dart';
import 'package:oladoc/DrawerScreens/My%20Profile.dart';
import 'package:oladoc/DrawerScreens/SuggestionOrFeedback.dart';
import 'package:oladoc/widgets/AlertDailog.dart';

class Sidedrawer extends StatefulWidget {
  const Sidedrawer({super.key});

  @override
  State<Sidedrawer> createState() => _SidedrawerState();
}

class _SidedrawerState extends State<Sidedrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(statusBarColor: AppColors.primaryBlue),

            child: DrawerHeader(
              decoration: BoxDecoration(color: AppColors.primaryBlue),
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Osama", style: AppTextStyle.appBarText),
                    Text("03184159975", style: AppTextStyle.appBarText),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: 0.0,
                            minHeight: 8,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("90", style: AppTextStyle.appBarText),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        // yahan sirf button ka action hoga
                        print("Profile completed");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        side: BorderSide(color: AppColors.white, width: 1),
                        // ✅ border
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero, // ✅ square corners
                        ),
                      ),
                      child: Text(
                        "Complete your profile",
                        style: AppTextStyle.appBarText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("My Profile", style: AppTextStyle.heading3),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const myProfile()),
              );
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
          Divider(),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("Recent Doctor", style: AppTextStyle.heading3),
            onTap:(){
              Navigator.pop(context);
              Navigator.push(context,
              MaterialPageRoute(builder: (context) =>const myProfile())
              );
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
          Divider(thickness: 1),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("My Lab Orders", style: AppTextStyle.heading3),
            onTap: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const myProfile()));
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
          Divider(thickness: 1),
          ListTile(
            title: Text("Wallet", style: AppTextStyle.heading3),
            onTap:(){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => myProfile()));
            },
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              // 👈 zaroori hai row ko shrink karne ke liye
              children: [
                Card(
                  color: AppColors.greyBackground,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    child: Text("Rs.00", style: GoogleFonts.lato(fontSize: 10)),
                  ),
                ),
                const SizedBox(width: 8),
                // 👈 wallet aur arrow ke beech thoda fasla
                Image.asset("assets/images/next.png", width: 15),
              ],
            ),
          ),
          Divider(thickness: 1),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("Refer a Friend", style: AppTextStyle.heading3),
            onTap:(){
              Navigator.pop(context);
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => myProfile())
              );
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
          Divider(),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("Give a feedback", style: AppTextStyle.heading3),
            onTap:(){
              Navigator.pop(context);
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Suggestionorfeedback())
              );
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
          Divider(),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            title: Text("LogOut", style: AppTextStyle.heading3),
            onTap:(){
              showDialog(
                 context:context,
                 builder: (context) => MyAlertDialog(
                    title: "Logout Screen",
                    message: "Are you Sure to logout",
                    onConfirm: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
                    },
                 ));
            },
            trailing: Image.asset("assets/images/next.png", width: 15),
          ),
        ],
      ),
    );
  }
}
