import 'package:flutter/material.dart';
import 'package:messenger/core/utility/app_radius.dart';

class MySearchField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final void Function(PointerDownEvent)? onTapOutside;
  const MySearchField({super.key, this.controller, this.focusNode, this.onTapOutside});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onTapOutside: onTapOutside,
      decoration: InputDecoration(
        isDense: true,
        hintText: "Send message",
        border: OutlineInputBorder(borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(AppRadius.circle),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(AppRadius.circle),
        ),
        filled: true,
        fillColor: color.surfaceContainer,
      ),
    );
  }
}
