import 'package:flutter/material.dart';
import 'package:todolist/page/history_page.dart';
import 'package:todolist/util/dialog.dart';
import 'package:todolist/util/todo_tile.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  // text controller
  final _controller = TextEditingController();

  // save History
  List<String> historyList = [];

  // list of todo tasks
  List<List<dynamic>> toDolist = [
    ['Do a project', false],
    ['drink a water', false],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.purple[200],
        title: const Padding(
          padding: EdgeInsets.only(left: 40.0),
          child: Center(
            child: Text(
              'To-Do List',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => navigateToHistory(),
            icon: const Icon(
              Icons.history,
              color: Colors.white,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple[200],
        shape: const CircleBorder(),
        onPressed: createnewtask,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: toDolist.length,
              itemBuilder: (BuildContext context, int index) {
                return TodoList(
                  taskname: toDolist[index][0] as String,
                  taskcompleted: toDolist[index][1] as bool,
                  onChanged: (value) => checkboxChanged(value, index),
                  deleteFunction: (context) => deletetask(index),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // checkbox was on tap
  void checkboxChanged(bool? value, int index) {
    setState(() {
      toDolist[index][1] = value;
      if (value == true) {
        historyList.add(toDolist[index][0]);
      }
    });
  }

  // save new task
  void saveNewtask() {
    setState(
      () {
        // add task to screen
        toDolist.add([_controller.text, false]);
        _controller.clear();
      },
    );
    // after save task and then pop up to screen
    Navigator.of(context).pop();
  }

  // create new task
  void createnewtask() {
    // show a box
    showDialog(
      context: (context),
      builder: (context) {
        return DialogBox(
          // controller tv ler text
          controller: _controller,
          // function save task button
          onsave: saveNewtask,
          // function cancel task button just click on button and pop to screen
          oncancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // delete task
  void deletetask(int index) {
    setState(
      () {
        // add history
        historyList.add(toDolist[index][0]);
        
        // removeAt mean remove but dynamic type
        // remove mean remove but bool type
        toDolist.removeAt(index);
      },
    );
  }

  // histroy page
  void navigateToHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryPage(historyList: historyList),
      ),
    );
  }
}
