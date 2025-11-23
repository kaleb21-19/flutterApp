import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({super.key, required this.controller,  this.obscureText=false, required this.keyboardType, required this.hintText, required this.leadingIcon, required this.suffixIcon, required this.label});

   final TextEditingController controller;
   final bool obscureText;
   final TextInputType? keyboardType;
   final String hintText;
   final IconData? leadingIcon;
   final IconData? suffixIcon;
   final String? label;
  

  
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
   
      decoration: InputDecoration(
          hintText: hintText,
          label:Text(label!),
          prefixIcon: Icon(leadingIcon),
          suffixIcon: Icon(suffixIcon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.grey,
            width: 1,
          ),
  
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.blue,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.grey,
            width: 1,
          ),
        ),

        
      ),
    );
  }
}