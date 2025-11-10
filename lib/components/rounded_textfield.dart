import "package:flutter/material.dart";
import "package:flash_chat/constants.dart";

class RoundedTextField extends StatelessWidget {
  const RoundedTextField({
    super.key,
    required this.onChanged,
    required this.hint,
    this.obscureText = false,
    this.keyboardType = TextInputType.name,
    });

  final Function onChanged;
  final String hint;
  final bool obscureText;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: keyboardType,
      textAlign: TextAlign.center,
      onChanged: (value) { onChanged(value); },
      decoration: kTextFieldDecoration.copyWith(hintText: hint),
      obscureText: obscureText,
    );
  }
}