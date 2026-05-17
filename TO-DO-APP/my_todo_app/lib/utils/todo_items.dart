import 'package:flutter/material.dart';

// This is a single TODO item widget
// It shows a checkbox, the task text, and a delete button
class TodoItems extends StatelessWidget {
  final bool isChecked; // Whether the task is done or not
  final Function(bool?)? onChanged; // Function when checkbox is clicked
  final String todoText; // The text of the task
  final VoidCallback onDelete; // Function when delete button is clicked

  const TodoItems({
    super.key,
    required this.isChecked,
    required this.onChanged,
    required this.todoText,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10), // space outside
      padding: const EdgeInsets.all(15), // space inside
      decoration: BoxDecoration(
        color: Colors.deepPurple, // background color
        borderRadius: BorderRadius.circular(10), // rounded corners
      ),
      child: Row(
        children: [
          // Checkbox for marking task as done
          Checkbox(
            value: isChecked,
            onChanged: onChanged,
            activeColor: Colors.white, // tick background
            checkColor: Colors.deepPurple, // tick color
          ),

          // Text showing the task
          Expanded(
            child: Text(
              todoText,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                decoration: isChecked
                    ? TextDecoration.lineThrough // strike-through if done
                    : null,
              ),
            ),
          ),

          // Delete button
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.white),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
