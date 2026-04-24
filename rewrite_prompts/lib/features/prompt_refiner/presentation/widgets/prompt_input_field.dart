import 'package:flutter/material.dart';

/// Desktop-friendly multiline field; relies on [ThemeData.inputDecorationTheme].
class PromptInputField extends StatelessWidget {
  const PromptInputField({
    super.key,
    required this.controller,
    this.hintText = 'أدخل النص باللهجة العراقية…',
    this.maxLines = 8,
    this.maxLength,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final int? maxLength;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        alignLabelWithHint: true,
      ),
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      style: Theme.of(context).textTheme.bodyLarge,
    );
  }
}
