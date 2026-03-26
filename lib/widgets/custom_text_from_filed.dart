import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextFromFiled extends StatelessWidget {
  CustomTextFromFiled({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.isPassword = false,
  });

  final String hintText;
  final bool isPassword;
  Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isPassword,
      validator: (value) => value!.isEmpty ? 'This field is required' : null,
      onChanged: onChanged,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white),
      ),
    );
  }
}
