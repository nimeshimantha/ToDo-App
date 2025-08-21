import 'package:flutter/material.dart';


class TodoTile extends StatelessWidget {
  final String title;
  final String? note;
  final bool done;
  final VoidCallback onDelete;
  final ValueChanged<bool?> onChanged;


  const TodoTile({
    super.key,
    required this.title,
    this.note,
    required this.done,
    required this.onDelete,
    required this.onChanged,
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: CheckboxListTile(
        value: done,
        onChanged: onChanged,
        title: Text(
          title,
          style: TextStyle(
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: (note != null && note!.isNotEmpty) ? Text(note!) : null,
        secondary: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
          tooltip: 'Delete',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}