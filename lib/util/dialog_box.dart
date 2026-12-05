// ignore_for_file: must_be_immutable

import 'package:exercitatio/util/btn.dart';
import 'package:material_ui/material_ui.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
DialogBox({super.key, required this.controller,required this.onSave,required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            // get user input
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add New Task",
              ),
            ),
            
            // btn to save and cancel
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Mybtn(text: "Svae", onPressed: onSave),
                const SizedBox(width: 33),
                Mybtn(text: "Cancel", onPressed: onCancel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
