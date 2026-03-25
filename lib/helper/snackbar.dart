
  import 'package:flutter/material.dart';

void ShowSnakBar(BuildContext context, String massege) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(massege)));
  }