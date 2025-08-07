import 'package:flutter/material.dart';
import 'package:state_management_examples/models/task.dart';
import 'package:provider/provider.dart';
import 'package:state_management_examples/models/task_data.dart';

class AddTaskScreen extends StatelessWidget {
  final void Function(String) addTaskCallback;
  AddTaskScreen(this.addTaskCallback);

  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    late String newTaskTittle;
    return Container(
      color: Color(0xff757575),
      child: Container(
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.only(topRight: Radius.circular(20.0), topLeft: Radius.circular(20.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Add Task',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.lightBlueAccent, fontSize: 30.0, fontWeight: FontWeight.w500),
            ),
            TextField(
              autofocus: true,
              textAlign: TextAlign.center,
              onChanged: (newText) {
                newTaskTittle = newText;
              },
              decoration: InputDecoration(
                enabledBorder:
                    UnderlineInputBorder(borderSide: BorderSide(color: Colors.lightBlueAccent)),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.lightBlueAccent, width: 2.0),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final task = Task(name: newTaskTittle);
                Provider.of<TaskData>(context, listen: false).addTask(newTaskTittle);
                Navigator.pop(context);
              },
              child: Text(
                'Add',
                style: TextStyle(color: Colors.white),
              ),
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.lightBlueAccent),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
