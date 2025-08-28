import 'package:flutter/material.dart';

InputDecoration textFieldDecoration(
    BuildContext context, IconData icon, String hintText) {
  return InputDecoration(
    prefixIcon: Icon(icon),
    fillColor: Theme.of(context).colorScheme.surface,
    filled: true,
    hintText: hintText,
    hintStyle: TextStyle(
      color: Theme.of(context).colorScheme.secondary,
    ),
    errorStyle: TextStyle(
      color: Theme.of(context).colorScheme.error,
      fontSize: 15,
    ),
    errorMaxLines: 5,
  );
}

InputDecoration dropdownDecoration(BuildContext context) {
  return InputDecoration(
    fillColor: Theme.of(context).colorScheme.surface,
    filled: true,
  );
}
