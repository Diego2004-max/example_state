import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: "Roboto",
      ),
      home: const HabitHomePage(),
    );
  }
}

class HabitHomePage extends StatefulWidget {
  const HabitHomePage({super.key});

  @override
  State<HabitHomePage> createState() => _HabitHomePageState();
}

class _HabitHomePageState extends State<HabitHomePage> {
  List<Map<String, dynamic>> habits = [];

  void addHabit(String title) {
    setState(() {
      habits.add({'title': title, 'completed': false});
    });
  }

  void toggleHabit(int index) {
    setState(() {
      habits[index]['completed'] = !habits[index]['completed'];
    });
  }

  void deleteHabit(int index) {
    setState(() {
      habits.removeAt(index);
    });
  }

  void showAddDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nuevo hábito"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Ej: Leer 20 minutos",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  addHabit(controller.text);
                  Navigator.pop(context);
                }
              },
              child: const Text("Agregar"),
            ),
          ],
        );
      },
    );
  }

  int get completedCount =>
      habits.where((habit) => habit['completed'] == true).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddDialog,
        label: const Text("Agregar"),
        icon: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // HEADER BONITO
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Habit Tracker",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Completados: $completedCount / ${habits.length}",
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // LISTA
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Checkbox(
                      activeColor: Colors.deepPurple,
                      value: habit['completed'],
                      onChanged: (_) => toggleHabit(index),
                    ),
                    title: Text(
                      habit['title'],
                      style: TextStyle(
                        fontSize: 16,
                        decoration: habit['completed']
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => deleteHabit(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
