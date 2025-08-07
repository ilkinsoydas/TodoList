import 'package:flutter/material.dart';

class TasksTile extends StatelessWidget {
  final String text;
  final bool ischecked;
  final void Function(bool?) checkboxCallBack;
  final VoidCallback? onLongPressCallback;

  TasksTile(
      {required this.text,
      required this.ischecked,
      required this.checkboxCallBack,
      this.onLongPressCallback});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        text,
        style: TextStyle(
          decoration: ischecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.lightBlueAccent,
        value: ischecked,
        onChanged: checkboxCallBack,
      ),
      onLongPress: onLongPressCallback,
    );
  }
}
