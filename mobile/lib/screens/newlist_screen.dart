import 'package:flutter/material.dart';

import '../models/todo_model.dart';
import '../services/todo_service.dart';

class NewListScreen extends StatefulWidget {

  final TodoList? existingList;

  const NewListScreen({
    super.key,
    this.existingList,
  });

  @override
  State<NewListScreen> createState() =>
      _NewListScreenState();
}

class _NewListScreenState
    extends State<NewListScreen> {

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController todoController =
      TextEditingController();

  List<TodoItem> todos = [];

  String selectedLabel = 'Personal';

  bool pinned = false;

  final List<String> labels = [
    'Personal',
    'Work',
    'Finance',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    // ===== MODO EDICIÓN =====
    if (widget.existingList != null) {

      final list = widget.existingList!;

      titleController.text = list.titulo;

      selectedLabel = list.etiqueta;

      pinned = list.pinned;

      todos = List.from(list.items);
    }
  }

  // ================= ADD TODO =================
  void addTodo() {

    if (todoController.text.trim().isEmpty) {
      return;
    }

    setState(() {

      todos.add(
        TodoItem(
          texto: todoController.text,
          completada: false,
        ),
      );

      todoController.clear();
    });
  }

  // ================= TOGGLE TODO =================
  void toggleTodo(int index) {

    setState(() {

      todos[index].completada =
          !todos[index].completada;
    });
  }

  // ================= DELETE TODO =================
  void deleteTodo(int index) {

    setState(() {
      todos.removeAt(index);
    });
  }

  // ================= SAVE =================
  Future<void> saveList() async {

    final newList = TodoList(

      id: widget.existingList?.id,

      titulo: titleController.text,

      etiqueta: selectedLabel,

      pinned: pinned,

      items: todos,
    );

    try {

      // ===== UPDATE =====
      if (widget.existingList != null) {

        await TodoService.updateTodoList(
          widget.existingList!.id!,
          newList,
        );

      } else {

        // ===== CREATE =====
        await TodoService.createTodoList(
          newList,
        );
      }

      if (mounted) {
        Navigator.pop(context, true);
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F5F5),

      floatingActionButton:
          FloatingActionButton(

        backgroundColor: Colors.black,

        onPressed: saveList,

        child: const Icon(
          Icons.check,
          color: Colors.white,
        ),
      ),

      body: SafeArea(

        child: Padding(

          padding:
              const EdgeInsets.symmetric(
            horizontal: 24,
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 20),

              // ================= HEADER =================
              Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(
                      Icons.arrow_back,
                    ),
                  ),

                  ElevatedButton(

                    onPressed: () {

                      setState(() {
                        pinned = !pinned;
                      });
                    },

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.black,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          8,
                        ),
                      ),
                    ),

                    child: Text(

                      pinned
                          ? 'Pinned'
                          : 'Pin',

                      style:
                          const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ================= TITLE =================
              TextField(

                controller: titleController,

                decoration:
                    const InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                ),

                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // ================= ADD TODO =================
              Row(
                children: [

                  const Icon(
                    Icons.grid_view_rounded,
                    size: 18,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: TextField(

                      controller:
                          todoController,

                      decoration:
                          const InputDecoration(
                        hintText: 'To-do',
                        border:
                            InputBorder.none,
                      ),

                      onSubmitted: (_) {
                        addTodo();
                      },
                    ),
                  ),

                  IconButton(
                    onPressed: addTodo,

                    icon: const Icon(
                      Icons.add,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= TODO LIST =================
              Expanded(

                child: ListView.builder(

                  itemCount: todos.length,

                  itemBuilder:
                      (context, index) {

                    final todo =
                        todos[index];

                    return Padding(

                      padding:
                          const EdgeInsets.only(
                        bottom: 14,
                      ),

                      child: Row(

                        children: [

                          GestureDetector(

                            onTap: () {
                              toggleTodo(index);
                            },

                            child: Icon(

                              todo.completada
                                  ? Icons
                                      .check_box
                                  : Icons
                                      .check_box_outline_blank,

                              size: 24,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(

                            child: GestureDetector(

                              onTap: () async {

                                final controller =
                                    TextEditingController(
                                  text: todo.texto,
                                );

                                final updatedText =
                                    await showDialog<String>(

                                  context: context,

                                  builder: (context) {

                                    return AlertDialog(

                                      title: const Text(
                                        'Editar tarea',
                                      ),

                                      content: TextField(

                                        controller: controller,

                                        autofocus: true,

                                        decoration:
                                            const InputDecoration(
                                          hintText:
                                              'Editar tarea',
                                        ),
                                      ),

                                      actions: [

                                        TextButton(

                                          onPressed: () {
                                            Navigator.pop(context);
                                          },

                                          child: const Text(
                                            'Cancelar',
                                          ),
                                        ),

                                        ElevatedButton(

                                          onPressed: () {

                                            Navigator.pop(
                                              context,
                                              controller.text,
                                            );
                                          },

                                          child: const Text(
                                            'Guardar',
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (updatedText != null &&
                                    updatedText.trim().isNotEmpty) {

                                  setState(() {

                                    todos[index] = TodoItem(

                                      id: todo.id,

                                      texto: updatedText,

                                      completada:
                                          todo.completada,
                                    );
                                  });
                                }
                              },

                              child: Text(

                                todo.texto,

                                style: TextStyle(

                                  fontSize: 16,

                                  decoration:
                                      todo.completada
                                          ? TextDecoration
                                              .lineThrough
                                          : null,
                                ),
                              ),
                            ),
                          ),
                          IconButton(

                            onPressed: () {
                              deleteTodo(index);
                            },

                            icon: const Icon(
                              Icons.delete_outline,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // ================= LABELS =================
              const Text(

                'Choose a label',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children:
                    labels.map((label) {

                  final isSelected =
                      selectedLabel ==
                          label;

                  return GestureDetector(

                    onTap: () {

                      setState(() {
                        selectedLabel =
                            label;
                      });
                    },

                    child: Container(

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration:
                          BoxDecoration(

                        color: isSelected
                            ? Colors.black
                            : Colors.grey,

                        borderRadius:
                            BorderRadius.circular(
                          8,
                        ),
                      ),

                      child: Text(

                        label,

                        style:
                            const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}