import 'package:flutter/material.dart';

class Passwordfield extends StatefulWidget {
    final String hintText;
    final TextEditingController controller;
    final String?  Function(String)? validator;
    void Function(String)? onChanged;

  Passwordfield({Key? key, required this.hintText, required this.controller ,this.validator,this.onChanged });
  @override
  State<Passwordfield> createState() => _PasswordfieldState();
}
class _PasswordfieldState extends State<Passwordfield> {
  bool obscure = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.0),
      child: TextFormField(
        controller: widget.controller,
        obscureText: obscure,
        validator: (value){
         if(widget.validator != null){
           return widget.validator!(value!);
         }
         return null;
        },
        decoration: InputDecoration(
          labelText: widget.hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6)
          ),
          suffixIcon: IconButton(
            icon: Icon(
              obscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                obscure = !obscure;
              });
            }
          ),
        ),
      ),
    );
  }
}
