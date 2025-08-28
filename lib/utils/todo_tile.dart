// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  Function(bool?)? onChanged;
  Function(BuildContext)? deleteTile;
  TodoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
    required this.deleteTile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      //Outter ToDo tile
      padding: EdgeInsets.only(top: 12.0, left: 4.0, right: 4.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(), 
          children: [
            SlidableAction(onPressed: deleteTile,icon: Icons.delete,backgroundColor: Colors.black45,autoClose: true,borderRadius: BorderRadius.circular(30),),
          ],
          ),
        child: Container(
          //Inner ToDo tile
          padding: EdgeInsets.only(
            top: 10.0,
            left: 4.0,
            bottom: 10.0,
            right: 4.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.grey[400],
          ),
          child: Row(
            children: [
              //Check Box
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
                activeColor: Colors.black,
              ),
              //Task Name
              // Text(taskName),
              Expanded(
                child: Text(taskName,
                  style: TextStyle(
                    fontSize: 20,
                    decoration: taskCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: taskCompleted ? Colors.grey[600] : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
