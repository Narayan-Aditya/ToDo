import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase {
  List todoList = [];

  final _myBox = Hive.box('todoBox');

  void createInitialData() {
    todoList = [
      ['Tap On Add Button to Create A New Task', false],
      ['Slide Right To Left For Delete Old Task', false],
    ];
  }

  //Load Data from DB
  void loadData(){
    todoList = _myBox.get("TODOLIST");
  }
  //Update DataBase
  void updateDataBase() {
    _myBox.put("TODOLIST", todoList);
  }
}
