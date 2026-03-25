import 'package:flutter/material.dart';

class Custombouttm extends StatelessWidget {
  // التصحيح: جعلنا الـ ontap نهائية (final) لتتوافق مع الـ StatelessWidget
  const Custombouttm({super.key, required this.buttom, required this.ontap});
  
  final String buttom;
  final VoidCallback? ontap; // إضافة كلمة final هنا تحل المشكلة

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(child: Text(buttom)),
      ),
    );
  }
}