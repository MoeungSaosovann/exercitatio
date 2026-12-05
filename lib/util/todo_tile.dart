// ignore_for_file: must_be_immutable

import 'package:material_ui/material_ui.dart';

class TodoTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  Function(bool?)? onChanged;
  
  TodoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left:20,right:20,top: 25),
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.yellow,
          borderRadius: BorderRadius.circular(12),
          ),
        child: Row(
          children: [
            //check box
            Checkbox(
              value: taskCompleted, 
              onChanged: onChanged,
              activeColor: Colors.black,
              ),

            //task name
            Text(
              taskName,
              style: TextStyle(decoration:taskCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
