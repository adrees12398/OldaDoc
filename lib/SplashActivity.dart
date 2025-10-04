import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class Splashactivity extends StatefulWidget {
  const Splashactivity({super.key});

  @override
  State<Splashactivity> createState() => _SplashactivityState();
}

class _SplashactivityState extends State<Splashactivity> {

  void initState() {
    super.initState();
        _navigate();

    // Timer(Duration(seconds: 3), () {
    //   Navigator.pushReplacementNamed(context, '/registration');
    // });

  }
  _navigate() async{
   await Future.delayed(Duration(seconds: 2));
   
   User? user = FirebaseAuth.instance.currentUser;

   if( user != null){
     Navigator.pushReplacementNamed(context, '/bottom');
   }else{
     Navigator.pushReplacementNamed(context, '/login');
   }


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/logod.png',
          width: 250,
          height: 250,
        ),
      ),
    );
  }
}
