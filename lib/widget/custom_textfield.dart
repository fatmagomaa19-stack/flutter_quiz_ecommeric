import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  TextEditingController contrroler = TextEditingController();
  final String label;
  final IconData prefixIcon;
  final IconData? sufixIcon;
  final bool obscure;

  CustomTextfield({
    super.key,
    required this.label,
    required this.prefixIcon,
    this.sufixIcon,
    this.obscure = false,
    required this.contrroler,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: contrroler,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(sufixIcon),
        border: OutlineInputBorder(borderRadius: .circular(20)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "plese fill data";
        } else if (label == "Name" && value.length < 3) {
          return "Name must be at least 3 char";
        } else if (label == "Email" && !value.contains("@gmail.com")) {
          return "enter avalid email";
        } else if (label == "Password" && value.length < 8) {
          return "Password must be at least 8 char";
        }
      },
    );
  }
}
