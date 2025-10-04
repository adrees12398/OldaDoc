import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oladoc/Authentication/auth_service.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/DoctorAuthentication/RegistrationScreen.dart';
import 'package:oladoc/widgets/PasswordField.dart';
import '../Colors/AppTextStyle.dart';

class Registration extends StatefulWidget {
  final name = TextEditingController();
  final email = TextEditingController();
  final phoneNo = TextEditingController();
  final password = TextEditingController();

  Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  final _formKey = GlobalKey<FormState>();

  bool _nameErrorShown = false;
  bool _emailErrorShown = false;
  bool _phoneErrorShown = false;
  bool _passwordErrorShown = false;

  // Validations...
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'This field only contains number';
    }

    if (value.length != 11) {
      return 'Phone number must be 11 digits';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _showFieldErrorOnce(
    String fieldName,
    String error,
    bool shownFlag,
    void Function() setFlag,
  ) {
    if (!shownFlag) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$fieldName Error: $error'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(10),
        ),
      );
      setFlag();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Form(
          key: _formKey, // ✅ Added form key for validation
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  height: height * 0.18,
                  child: Image.asset("assets/images/logod.png"),
                ),
              ),
              SizedBox(height: height * 0.02),
              _TextHeading("Registration Here ", width),
              _Textbody("We Care Your Health", width),
              SizedBox(height: 5),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> DoctorRegistrationPage()));
              }, child: Text("Are You doctor? click here",style: AppTextStyle.bodyText,)),
              SizedBox(height: height * 0.02),

              // 🔹 NAME FIELD
              _hintTextBody("Enter Name", width),
              SizedBox(height: height * 0.01),
              inputFieldWidget(
                widget.name,
               keyboardType:  TextInputType.text,
                hint: "Enter Name",
                icon: Icons.person,
                width: width,
                validator: _validateName,

              ),

              SizedBox(height: height * 0.015),

              _hintTextBody("Enter Email", width),
              SizedBox(height: height * 0.01),
              inputFieldWidget(
                widget.email,
                hint: "Enter Email",
                icon: Icons.mail,
                width: width,
                validator: _validateEmail,
              ),

              SizedBox(height: height * 0.015),

              // 🔹 PHONE FIELD
              _hintTextBody("Enter Mobile No", width),
              SizedBox(height: height * 0.01),
              inputFieldWidget(
                widget.phoneNo,
                keyboardType: TextInputType.number,
                hint: "Enter Phone No",
                icon: Icons.phone,
                width: width,
                validator: _validatePhone,

              ),

              SizedBox(height: height * 0.015),

              // 🔹 PASSWORD FIELD
              _hintTextBody("Enter Password", width),
              SizedBox(height: height * 0.01),
              Passwordfield(
                controller: widget.password,
                hintText: 'Enter Your Password',
                validator: _validatePassword,
                onChanged: (value) {
                  final error = _validateEmail(value);
                  if (error != null) {
                    _showFieldErrorOnce(
                      "Password",
                      error,
                      _passwordErrorShown,
                      () {
                        setState(() {
                          _passwordErrorShown = true;
                        });
                      },
                    );
                  }
                },
              ),
              SizedBox(height: height * 0.025),
              _Button("Register", width, height),


            ],
          ),
        ),
      ),
    );
  }

  Widget _TextHeading(String title, double width) {
    return Padding(
      padding: EdgeInsets.only(left: width * 0.02),
      child: Text(
        title,
        style: AppTextStyle.loginTitle.copyWith(fontSize: width * 0.055),
      ),
    );
  }

  Widget _Textbody(String text, double width) {
    return Padding(
      padding: EdgeInsets.only(left: width * 0.02),
      child: Text(
        text,
        style: AppTextStyle.bodyText.copyWith(fontSize: width * 0.04),
      ),
    );
  }

  Widget _hintTextBody(String text, double width) {
    return Padding(
      padding: EdgeInsets.only(left: width * 0.02),
      child: Text(
        text,
        style: AppTextStyle.hintText.copyWith(fontSize: width * 0.035),
      ),
    );
  }

  Widget inputFieldWidget(
    TextEditingController controller, {
    required String hint,
    required IconData icon,

    required double width,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputformatter,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: hint,
        suffixIcon: Icon(icon, size: width * 0.06),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
      obscureText: obscure,
      validator: validator,
      keyboardType: keyboardType,
      inputFormatters: inputformatter,
      onChanged: onChanged,
    );
  }

  Widget _Button(String btnText, double width, double height) {
    return SizedBox(
      width: double.infinity,
      height: height * 0.06,
      child: ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            String name = widget.name.text.trim();
            String email = widget.email.text.trim();
            String phoneNo = widget.phoneNo.text.trim();
            String password = widget.password.text.trim();
            var auth = AuthService();
            var user = await auth.registerWithEmailPassword(email, password);
            if (user != null) {
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .set({
                    'name': name,
                    'email': email,
                    'phoneNo': phoneNo,
                    'createdAt': DateTime.now(),
                  });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Registration Successful ✅"),
                  backgroundColor: Colors.green,
                ),
              );
              widget.name.clear();
              widget.email.clear();
              widget.phoneNo.clear();
              widget.password.clear();
              // Navigator.pushReplacementNamed(context, "/login");
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Registration Failed ❌"),
                  backgroundColor: Colors.red,
                ),
              );
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Please fix the errors in the form"),
                backgroundColor: Colors.orange,
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          btnText,
          style: AppTextStyle.buttonHeading.copyWith(fontSize: width * 0.045),
        ),
      ),
    );
  }
}
