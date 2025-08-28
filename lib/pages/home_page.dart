import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/Data/database.dart';
import 'package:todo/utils/dialog_box.dart';
import 'package:todo/utils/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ToDoDataBase db = ToDoDataBase();

  //Reference the Hive Box
  final _myBox = Hive.box('todoBox');

  @override
  void initState() {
    if (_myBox.get("TODOLIST") == null) {
      db.createInitialData();
    }else{
      db.loadData();
    }

    super.initState();
  }

  //text field Controller
  final _controller = TextEditingController();

 

  //Check Box Tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateDataBase();
  }

  //Method for save new task
  void saveNewTask() {
    if (_controller.text == '') {
    } else {
      setState(() {
        db.todoList.add([_controller.text, false]);
        _controller.clear();
      });
      Navigator.of(context).pop();
      db.updateDataBase();
    }
  }

  //Method for Cancel Button
  void cancelNewTask() {
    Navigator.of(context).pop();
    _controller.clear();
  }

  //Create New Task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: cancelNewTask,
        );
      },
    );
  }

  //Function for Delete Task
  void deleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
      db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //App Bar
      appBar: AppBar(
        centerTitle: true,
        title: Text('TODO', style: TextStyle(color: Colors.white70)),
        backgroundColor: const Color.fromARGB(174, 0, 0, 0),
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
        ),
      ),

      //Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Color.fromARGB(174, 0, 0, 0),
        hoverColor: Colors.white,
        disabledElevation: 0,
        child: Icon(Icons.add, color: Colors.grey[400]),
      ),

      //Application Main Display
      backgroundColor: Colors.grey[600],

      //Application Body
      body: ListView.builder(
        itemCount: db.todoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.todoList[index][0],
            taskCompleted: db.todoList[index][1],
            onChanged: (value) {
              checkBoxChanged(value, index);
            },
            deleteTile: (context) => deleteTask(index),
          );
        },
      ),
    );
  }
}
