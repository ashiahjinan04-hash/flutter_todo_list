import 'package:flutter/material.dart';

import 'models/todo.dart';
import 'services/api_service.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {

  @override
  State<TodoHomePage> createState() =>
      _TodoHomePageState();
}

class _TodoHomePageState
    extends State<TodoHomePage> {

  List<Todo> todos = [];

  TextEditingController titleController =
  TextEditingController();

  TextEditingController
  descriptionController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    loadTodos();
  }

  // Load Todos
  Future loadTodos() async {

    final data =
    await ApiService.getTodos();

    setState(() {

      todos = data.map<Todo>((json) {

        return Todo.fromJson(json);

      }).toList();
    });
  }

  // Add Todo
  Future addTodo() async {

    await ApiService.addTodo(
      titleController.text,
      descriptionController.text,
    );

    titleController.clear();
    descriptionController.clear();

    loadTodos();
  }
  void showEditDialog(Todo todo) {

    TextEditingController editTitle =
    TextEditingController(
        text: todo.title);

    TextEditingController
    editDescription =
    TextEditingController(
        text: todo.description);

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: Text("Edit Task"),

          content: Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              TextField(
                controller: editTitle,
              ),

              SizedBox(height: 10),

              TextField(
                controller:
                editDescription,
              ),
            ],
          ),

          actions: [

            ElevatedButton(

              onPressed: () async {

                await ApiService.updateTodo(

                  todo.id,

                  editTitle.text,

                  editDescription.text,
                );

                Navigator.pop(context);

                loadTodos();
              },

              child: Text("Save"),
            )
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("TODO APP"),
        centerTitle: true,
      ),

      body: Padding(

        padding: EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: titleController,

              decoration: InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            TextField(

              controller:
              descriptionController,

              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: addTodo,

                child: Text("ADD TASK"),
              ),
            ),

            SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount: todos.length,

                itemBuilder: (context, index) {

                  final todo = todos[index];

                  return Card(

                    margin: EdgeInsets.only(
                      bottom: 10,
                    ),

                    child: Padding(

                      padding: EdgeInsets.all(10),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Row(

                            children: [

                              Checkbox(

                                value: todo.isCompleted,

                                onChanged: (value) async {

                                  await ApiService.toggleTodo(
                                    todo.id,
                                  );

                                  loadTodos();
                                },
                              ),

                              Expanded(

                                child: Text(

                                  todo.title,

                                  style: TextStyle(

                                    fontSize: 18,

                                    fontWeight:
                                    FontWeight.bold,

                                    decoration:
                                    todo.isCompleted

                                        ? TextDecoration
                                        .lineThrough

                                        : TextDecoration
                                        .none,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 5),

                          Padding(

                            padding: EdgeInsets.only(
                              left: 12,
                            ),

                            child: Text(
                              todo.description,
                            ),
                          ),

                          SizedBox(height: 10),

                          Padding(

                            padding: EdgeInsets.only(
                              left: 12,
                            ),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Text(
                                  "Created: ${todo.createdAt}",
                                ),

                                Text(
                                  "Updated: ${todo.updatedAt}",
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 10),

                          Row(

                            mainAxisAlignment:
                            MainAxisAlignment.end,

                            children: [

                              ElevatedButton(

                                onPressed: () {

                                  showEditDialog(todo);
                                },

                                child: Text("Edit"),
                              ),

                              SizedBox(width: 10),

                              ElevatedButton(

                                onPressed: () async {

                                  await ApiService.deleteTodo(
                                    todo.id,
                                  );

                                  loadTodos();
                                },

                                child: Text("Delete"),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}