import 'package:bmiproject/core/colors/AppColors.dart';
import 'package:flutter/material.dart';

class textformfield extends StatelessWidget {
  const textformfield({
    super.key,
    required this.title,
    this.prefix,
    this.suffix,
    required this.Controller,
    required this.Keyboard,
    required String? Function(dynamic value) validator,
  });
  final String title;
  final IconButton? prefix;
  final IconButton? suffix;
  final TextEditingController Controller;
  final TextInputType Keyboard;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        TextFormField(
          controller: Controller,
          keyboardType: Keyboard,
          decoration: InputDecoration(
            suffixIcon: suffix,
            suffixIconColor: AppColors.Primary_Color,
            prefixIcon: prefix,
            prefixIconColor: AppColors.Primary_Color,
            fillColor: AppColors.textform,
            filled: true,
            border: InputBorder.none,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.transparent),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.transparent),
            ),
          ),
        ),
      ],
    );
  }
}
