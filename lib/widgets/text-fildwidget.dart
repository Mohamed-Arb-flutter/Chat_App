import 'package:flutter/material.dart';

class TextFormfild extends StatelessWidget {
  TextFormfild({
    super.key,
    required this.Texthint,
    required this.onchange,
    this.obscure = false,
  });
  final String Texthint;
  bool? obscure;
  final Function(String)? onchange; // إضافة final لضمان استقرار الكود
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: Colors.white),
      obscureText: obscure!,
      validator: (data) {
        if (data!.isEmpty) {
          return "filed is required";
        }
      },
      onChanged: onchange,
      decoration: InputDecoration(
        // التصحيح هنا: hintText تقبل نص مباشرة وليس Widget
        hintText: Texthint,
        hintStyle: const TextStyle(color: Colors.white54),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(16),
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
