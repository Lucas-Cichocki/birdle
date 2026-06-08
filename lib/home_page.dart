import 'package:flutter/material.dart';

import 'task.dart';
import 'task_repositorio.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final repository = TaskRepository();

  List<Task> tasks = [];
  int? editingId;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    tasks = await repository.findAll();

    setState(() {});
  }

  Future<void> saveTask() async {

  if (editingId == null) {

    await repository.create(
      Task(
        title: titleController.text,
        description: descriptionController.text,
      ),
    );

  } else {

    await repository.update(
      Task(
        id: editingId,
        title: titleController.text,
        description: descriptionController.text,
      ),
    );

    setState(() {
  editingId = null;
});
  }

  titleController.clear();
  descriptionController.clear();

  loadTasks();
}

Future<void> deleteTask(int id) async {
  await repository.delete(id);

  loadTasks();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Lista de Tarefas"),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: "Título",
            ),
          ),

          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(
              labelText: "Descrição",
            ),
          ),

          ElevatedButton(
            onPressed: saveTask,
            child: Text(
              editingId == null ? "Salvar" : "Atualizar",
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {

                final task = tasks[index];

                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          titleController.text = task.title;
                          descriptionController.text = task.description;

                          setState(() {
                            editingId = task.id;
                          });
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          deleteTask(task.id!);
                        },
                      ),

                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
}