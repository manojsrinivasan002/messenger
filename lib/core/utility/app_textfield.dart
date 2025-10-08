import 'package:flutter/material.dart';
import 'package:messenger/core/utility/app_radius.dart';

class AppTextfield extends StatelessWidget {
  final String? hintText;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool obscureText;
  final FocusNode? focusNode;
  final void Function(PointerDownEvent)? onTapOutside;
  const AppTextfield({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.keyboardType,
    this.validator,
    this.controller,
    this.obscureText = false,
    this.focusNode,
    this.onTapOutside,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true,
      keyboardType: keyboardType,
      validator: validator,
      controller: controller,
      obscureText: obscureText,
      focusNode: focusNode,
      onTapOutside: onTapOutside,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        prefixIcon: prefixIcon,
        hintText: hintText,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
      ),
    );
  }
}
