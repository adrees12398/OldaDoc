import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:oladoc/Authentication/Registration.dart';
import 'package:oladoc/Authentication/auth_service.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/widgets/PasswordField.dart';
import '../Colors/AppTextStyle.dart' show AppTextStyle;
import '../widgets/checkBox.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService authService = AuthService();

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;

  void _login() async {
    setState(() => isLoading = true);

    User? user = await widget.authService.loginWithEmailPassword(
      widget.emailController.text.trim(),
      widget.passwordController.text.trim(),
    );

    setState(() => isLoading = false);

    if (user != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login successful ✅")));
      Navigator.pushReplacementNamed(context, "/home");
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login failed ❌")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenHeight * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ✅ Logo
            Center(
              child: SizedBox(
                height: screenHeight * 0.15,
                child: Image.asset(
                  "assets/images/logod.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),

            /// ✅ Headings
            _TextHeading("User Login Here", screenWidth),
            _Textbody("We Care your Health", screenWidth),
            SizedBox(height: screenHeight * 0.04),

            /// ✅ Email
            _hintTextBody("Enter Email", screenWidth),
            SizedBox(height: screenHeight * 0.01),
            inputFieldWidget(
              widget.emailController,
              hint: "Enter Email",
              icon: Icons.mail,
              fontSize: screenWidth * 0.04,
            ),
            SizedBox(height: screenHeight * 0.02),

            /// ✅ Password
            _hintTextBody("Enter Password", screenWidth),
            SizedBox(height: screenHeight * 0.01),
            Passwordfield(
              controller: widget.passwordController,
              hintText: "Enter Password",
            ),
            SizedBox(height: screenHeight * 0.01),

            /// ✅ Checkbox
            CheckBoxExample(),
            SizedBox(height: screenHeight * 0.02),

            /// ✅ Button
            _Button("Log In", _login, isLoading, screenWidth),
            SizedBox(height: 10),
            _2Button("Google", _login, isLoading, screenWidth),
            SizedBox(height: 12),

            TextButton(
              onPressed: () {
                style:
                TextButton.styleFrom(foregroundColor: Colors.black);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Registration()),
                );
              },
              child: Text(
                "Are You want to create account? Sign Up",
                style: AppTextStyle.heading3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _TextHeading(String title, double screenWidth) {
  return Text(
    title,
    style: AppTextStyle.loginTitle.copyWith(fontSize: screenWidth * 0.06),
  );
}

Widget _Textbody(String norText, double screenWidth) {
  return Text(
    norText,
    style: AppTextStyle.bodyText.copyWith(fontSize: screenWidth * 0.04),
  );
}

Widget _hintTextBody(String norText, double screenWidth) {
  return Text(
    norText,
    style: AppTextStyle.hintText.copyWith(fontSize: screenWidth * 0.035),
  );
}

Widget inputFieldWidget(
  TextEditingController controller, {
  required String hint,
  required IconData icon,
  bool obscure = false,
  double fontSize = 14,
}) {
  return TextField(
    controller: controller,
    style: TextStyle(fontSize: fontSize),
    decoration: InputDecoration(
      labelText: hint,
      suffixIcon: Icon(icon, size: fontSize * 1.5),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
    ),
    obscureText: obscure,
  );
}

Widget _Button(
  String btnText,
  VoidCallback onPressed,
  bool isLoading,
  double screenWidth,
) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        padding: EdgeInsets.symmetric(vertical: screenWidth * 0.04),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: isLoading
          ? const CircularProgressIndicator(color: Colors.white)
          : Text(
              btnText,
              style: AppTextStyle.buttonHeading.copyWith(
                fontSize: screenWidth * 0.045,
              ),
            ),
    ),
  );
}

Widget _2Button(
  String btnText,
  VoidCallback onPressed,
  bool isLoading,
  double screenWidth,
) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white,
        padding: EdgeInsets.symmetric(vertical: screenWidth * 0.04),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: Image.asset(
        "assets/images/google.png", // ✅ apna Google logo asset
        height: screenWidth * 0.06,
      ),
      label: isLoading
          ? const CircularProgressIndicator(color: Colors.black)
          : Text(
              btnText,
              style: AppTextStyle.buttonHeading.copyWith(
                fontSize: screenWidth * 0.045,
                color: Colors.black, // Google ke liye text black rakho
              ),
            ),
    ),
  );
}
