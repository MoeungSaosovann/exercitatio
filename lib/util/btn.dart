// ignore_for_file: must_be_immutable

import 'package:material_ui/material_ui.dart';

class Mybtn extends StatelessWidget {
  final String text;
  VoidCallback onPressed;
  Mybtn({
    super.key, 
    required this.text, 
    required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
      return MaterialButton(
        onPressed: onPressed,
        color: Theme.of(context).primaryColor,
        child: Text(text),
      );
  }
}
