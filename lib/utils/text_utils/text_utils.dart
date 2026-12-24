import 'package:flutter/material.dart';

class TextUtils {
  static TextStyle heading1(BuildContext context, {Color? color}) => TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      );

  static TextStyle heading2(BuildContext context, {Color? color}) => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      );

  static TextStyle bodyText(BuildContext context, {Color? color}) => TextStyle(
        fontSize: 14,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      );

  static TextStyle caption(BuildContext context, {Color? color}) => TextStyle(
        fontSize: 12,
        color: color ?? Colors.grey,
      );
}
