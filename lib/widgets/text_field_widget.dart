import 'package:flutter/material.dart';
import 'package:quick_change_over/utils/colors.dart';
import 'package:quick_change_over/utils/custom_text_style.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.onTap,
    required this.onChange,
    required this.textInputType,
    this.controller,
    required this.label,
    required this.hint,
  });
  final VoidCallback onTap;
  final ValueChanged<String> onChange;
  final TextInputType textInputType;
  final TextEditingController? controller;
  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: textInputType,
      onChanged: (value) => onChange.call(value),
      style: CustomTextStyle.bodyLarge,
      textAlignVertical: TextAlignVertical.center,
      onTap: () => onTap.call(),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle:
            CustomTextStyle.bodyLarge.copyWith(color: CustomColor.neutral300),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: CustomColor.neutral100, width: 1)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: CustomColor.neutral100, width: 1)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: CustomColor.primary, width: 1)),
      ),
    );
  }
}
