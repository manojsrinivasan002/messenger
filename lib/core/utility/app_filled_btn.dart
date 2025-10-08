import 'package:flutter/material.dart';
import 'package:messenger/core/utility/app_radius.dart';

class AppFilledBtn extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? child;
  const AppFilledBtn({super.key, this.onPressed, this.child});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(Size(double.infinity, 50)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.circle)),
        ),
        backgroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.primary),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
