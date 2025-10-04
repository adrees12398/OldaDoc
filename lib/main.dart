import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Authentication/Login.dart';
import 'package:oladoc/Authentication/Registration.dart';
import 'package:oladoc/CardListenerScreen/DoctorDetailScreen.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/DoctorAuthentication/RegistrationScreen.dart';
import 'package:oladoc/SplashActivity.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:oladoc/Services/NotificationServices.dart';
import 'package:oladoc/widgets/BottomNavigation.dart';
import 'package:path/path.dart';
import 'BottomNavigationBar/HomeScreen.dart';
import 'Services/localNotificationServices.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  LocalNotificationService.initialize();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryBlue,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      initialRoute: '/',

      routes: {
        '/': (context) => DoctorRegistrationPage(),
        '/registration': (context) => Registration(),
        '/login': (context) => LoginPage(),
        '/home': (context) => HomeScreen(),
        '/bottom': (context) => Bottomnavigation(),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }

}
