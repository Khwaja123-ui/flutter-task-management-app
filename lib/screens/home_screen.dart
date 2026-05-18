import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {

  @override
  _HomeScreenState createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  List<Task> tasks = [];

  TextEditingController taskController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // Load saved tasks
  Future<void> loadTasks() async {

    tasks = await StorageService.loadTasks();

    setState(() {});
  }

  // Add task
  void addTask() {

    String title =
    taskController.text.trim();

    if (title.isNotEmpty) {

      setState(() {

        tasks.add(
          Task(title: title),
        );
      });

      taskController.clear();

      StorageService.saveTasks(tasks);
    }
  }

  // Delete task
  void deleteTask(int index) {

    setState(() {

      tasks.removeAt(index);
    });

    StorageService.saveTasks(tasks);
  }

  // Toggle completion
  void toggleTask(int index) {

    setState(() {

      tasks[index].isCompleted =
      !tasks[index].isCompleted;
    });

    StorageService.saveTasks(tasks);
  }

  // Show Add Task Dialog
  void showAddTaskDialog() {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: Text("Add Task"),

          content: TextField(
            controller: taskController,

            decoration: InputDecoration(
              hintText: "Enter task",
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                addTask();

                Navigator.pop(context);
              },

              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text("Task Manager"),

        backgroundColor: Colors.blue,

        actions: [

          IconButton(
            icon: Icon(Icons.add),

            onPressed: () {
              showAddTaskDialog();
            },
          ),
        ],
      ),

      body: tasks.isEmpty

          ? Center(
        child: Text(
          "No Tasks Available",
          style: TextStyle(
            fontSize: 20,
          ),
        ),
      )

          : ListView.builder(

        itemCount: tasks.length,

        itemBuilder:
            (context, index) {

          return Card(

            margin: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),

            child: ListTile(

              leading: Checkbox(

                value:
                tasks[index]
                    .isCompleted,

                onChanged: (value) {
                  toggleTask(index);
                },
              ),

              title: Text(

                tasks[index].title,

                style: TextStyle(

                  fontSize: 18,

                  decoration:
                  tasks[index]
                      .isCompleted
                      ? TextDecoration
                      .lineThrough
                      : TextDecoration
                      .none,
                ),
              ),

              trailing: IconButton(

                icon: Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                onPressed: () {
                  deleteTask(index);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}