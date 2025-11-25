import 'package:flutter/material.dart';

class CustomInputDecoration {
  final String label;
  final String hint;
  final Icon icon;

  CustomInputDecoration(this.label, this.hint, this.icon);

  InputDecoration customInputDecoration() {
    return InputDecoration(
      label: Text(label),
      hintText: hint,
      prefixIcon: icon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
