import 'package:flutter/material.dart';
import 'package:my_todo_app/utils/todo_items.dart'; // Import our TodoItems widget

void main() {
  runApp(const MyApp());
}

// Main app widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove the debug banner
      home: const MyHome(),
    );
  }
}

// Home screen of the app
class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  // List of tasks
  List<Map<String, dynamic>> todos = [
    {"text": "Learn Flutter", "done": false},
    {"text": "Build a TODO app", "done": true},
  ];

  // Controller for the TextField (to get text input)
  final TextEditingController _controller = TextEditingController();

  // Function to toggle checkbox
  void toggleCheck(int index, bool? value) {
    setState(() {
      todos[index]["done"] = value ?? false;
    });
  }

  // Function to delete a task
  void deleteTask(int index) {
    setState(() {
      todos.removeAt(index);
    });
  }

  // Function to add a new task
  void addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        todos.add({"text": _controller.text.trim(), "done": false});
        _controller.clear(); // Clear the text field after adding
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200], // Background color of the page

      appBar: AppBar(
        title: const Text("TODO"),
        backgroundColor: Colors.deepPurple[400],
        elevation: 10, // Shadow under app bar
      ),

      body: Column(
        children: [
          // Expanded widget makes list take all space above input area
          Expanded(
            child: ListView.builder(
              itemCount: todos.length, // How many tasks
              itemBuilder: (context, index) {
                return TodoItems(
                  isChecked: todos[index]["done"], // Done or not
                  todoText: todos[index]["text"], // Task text
                  onChanged: (value) => toggleCheck(index, value), // Tick box
                  onDelete: () => deleteTask(index), // Delete button
                );
              },
            ),
          ),

          // Input area to add new tasks
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                // Text field for typing new task
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Enter new task",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10), // Small space between text field and button

                // Add button
                ElevatedButton(
                  onPressed: addTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple[400],
                  ),
                  child: const Text("Add"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
