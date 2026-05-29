import 'dart:math';

import 'package:flutter/material.dart';

import '../models/todo_model.dart';
import '../services/todo_service.dart';
import 'newlist_screen.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  late Future<List<TodoList>>
      futureTodos;

  bool showPinnedOnly = false;

  final List<Color> pastelColors = [

    const Color(0xFFF5EBDD),

    const Color(0xFFDDF3E3),

    const Color(0xFFEADCF8),

    const Color(0xFFF8DCDC),

    const Color(0xFFDDEBF7),

    const Color(0xFFFFF1CC),
  ];

  @override
  void initState() {

    super.initState();

    loadTodos();
  }

  void loadTodos() {

    futureTodos =
        TodoService.getTodoLists();
  }

  Color getRandomPastelColor(
    int index,
  ) {

    return pastelColors[
        index % pastelColors.length];
  }

  Future<void> deleteList(
    int id,
  ) async {

    await TodoService.deleteTodoList(
      id,
    );

    setState(() {
      loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F5F5),

      floatingActionButton:
          FloatingActionButton(

        backgroundColor: Colors.black,

        onPressed: () async {

          await Navigator.push(

            context,

            MaterialPageRoute(
              builder: (context) =>
                  const NewListScreen(),
            ),
          );

          setState(() {
            loadTodos();
          });
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 32,
        ),
      ),

      body: SafeArea(

        child: Padding(

          padding:
              const EdgeInsets.symmetric(
            horizontal: 24,
          ),

          child: Column(

            children: [

              const SizedBox(height: 20),

              // ================= HEADER =================
              Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  Row(
                    children: [

                      Container(

                        width: 38,
                        height: 38,

                        decoration: BoxDecoration(

                          border: Border.all(
                            color: Colors.black,
                            width: 1.5,
                          ),

                          borderRadius:
                              BorderRadius.circular(
                            8,
                          ),
                        ),

                        child: const Icon(
                          Icons.check,
                          size: 24,
                        ),
                      ),

                      const SizedBox(width: 10),

                      const Text(

                        'To-Do List FW',

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Icon(
                    Icons.search,
                    size: 32,
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ================= TABS =================
              Container(

                height: 55,

                decoration: BoxDecoration(

                  color:
                      const Color(0xFFE0E0E0),

                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),

                child: Row(

                  children: [

                    // ===== ALL LIST =====
                    Expanded(

                      child: GestureDetector(

                        onTap: () {

                          setState(() {

                            showPinnedOnly =
                                false;
                          });
                        },

                        child: Container(

                          decoration: BoxDecoration(

                            color: !showPinnedOnly
                                ? Colors.black
                                : Colors.transparent,

                            borderRadius:
                                BorderRadius.circular(
                              12,
                            ),
                          ),

                          alignment:
                              Alignment.center,

                          child: Text(

                            'All List',

                            style: TextStyle(

                              color:
                                  !showPinnedOnly
                                      ? Colors.white
                                      : Colors.grey,

                              fontWeight:
                                  FontWeight.w600,

                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ===== PINNED =====
                    Expanded(

                      child: GestureDetector(

                        onTap: () {

                          setState(() {

                            showPinnedOnly =
                                true;
                          });
                        },

                        child: Container(

                          decoration: BoxDecoration(

                            color: showPinnedOnly
                                ? Colors.black
                                : Colors.transparent,

                            borderRadius:
                                BorderRadius.circular(
                              12,
                            ),
                          ),

                          alignment:
                              Alignment.center,

                          child: Text(

                            'Pinned',

                            style: TextStyle(

                              color:
                                  showPinnedOnly
                                      ? Colors.white
                                      : Colors.grey,

                              fontWeight:
                                  FontWeight.w600,

                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ================= CONTENT =================
              Expanded(

                child: FutureBuilder<
                    List<TodoList>>(

                  future: futureTodos,

                  builder:
                      (context, snapshot) {

                    // ===== LOADING =====
                    if (snapshot
                            .connectionState ==
                        ConnectionState
                            .waiting) {

                      return const Center(
                        child:
                            CircularProgressIndicator(),
                      );
                    }

                    // ===== ERROR =====
                    if (snapshot.hasError) {

                      return Center(

                        child: Text(
                          'Error: ${snapshot.error}',
                        ),
                      );
                    }

                    List<TodoList> todos =
                        snapshot.data ?? [];

                    // ===== FILTER PINNED =====
                    if (showPinnedOnly) {

                      todos = todos
                          .where(
                            (todo) =>
                                todo.pinned,
                          )
                          .toList();
                    }

                    // ===== EMPTY =====
                    if (todos.isEmpty) {

                      return const Center(

                        child: Text(

                          'No lists yet',

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      );
                    }

                    // ===== LIST =====
                    return ListView.builder(

                      itemCount: todos.length,

                      itemBuilder:
                          (context, index) {

                        final todo =
                            todos[index];

                        final cardColor =
                            getRandomPastelColor(
                          index,
                        );

                        return GestureDetector(

                          // ===== DOUBLE TAP =====
                          onDoubleTap: () async {

                            await Navigator.push(

                              context,

                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        NewListScreen(
                                          existingList:
                                              todo,
                                        ),
                              ),
                            );

                            setState(() {
                              loadTodos();
                            });
                          },

                          // ===== SINGLE TAP =====
                          onTap: () {

                            setState(() {

                              todo.expanded =
                                  !todo.expanded;
                            });
                          },

                          child: AnimatedContainer(

                            duration:
                                const Duration(
                              milliseconds: 300,
                            ),

                            margin:
                                const EdgeInsets.only(
                              bottom: 20,
                            ),

                            padding:
                                const EdgeInsets.all(
                              22,
                            ),

                            decoration: BoxDecoration(

                              color: cardColor,

                              borderRadius:
                                  BorderRadius.circular(
                                24,
                              ),

                              border: Border.all(
                                color: Colors.black,
                                width: 1,
                              ),
                            ),

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                // ===== TOP =====
                                Row(

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Expanded(

                                      child: Column(

                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,

                                        children: [

                                          Text(

                                            todo.titulo,

                                            style:
                                                const TextStyle(
                                              fontSize:
                                                  28,

                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                            ),
                                          ),

                                          const SizedBox(
                                            height: 12,
                                          ),

                                          Row(

                                            children: [

                                              Container(

                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal:
                                                      10,

                                                  vertical:
                                                      4,
                                                ),

                                                decoration:
                                                    BoxDecoration(

                                                  color:
                                                      Colors.black,

                                                  borderRadius:
                                                      BorderRadius.circular(
                                                    6,
                                                  ),
                                                ),

                                                child: Text(

                                                  todo.etiqueta,

                                                  style:
                                                      const TextStyle(
                                                    color:
                                                        Colors.white,

                                                    fontSize:
                                                        10,
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(
                                                width: 12,
                                              ),

                                              const Icon(
                                                Icons
                                                    .calendar_today,
                                                size:
                                                    14,
                                              ),

                                              const SizedBox(
                                                width: 6,
                                              ),

                                              Text(
                                                todo.createdAt != null
                                                    ? DateFormat(
                                                        'dd/MM/yyyy',
                                                      ).format(
                                                        DateTime.parse(
                                                          todo.createdAt!,
                                                        ),
                                                      )
                                                    : '',
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                ),
                                              ),                                              
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    // ===== DELETE =====
                                    IconButton(

                                      onPressed: () {

                                        if (todo.id !=
                                            null) {

                                          deleteList(
                                            todo.id!,
                                          );
                                        }
                                      },

                                      icon: const Icon(
                                        Icons.delete,
                                      ),
                                    ),
                                  ],
                                ),

                                // ===== EXPANDED TASKS =====
                                if (todo.expanded) ...[

                                  const SizedBox(
                                    height: 22,
                                  ),

                                  Column(

                                    children: todo.items
                                        .map(
                                          (item) =>
                                              Padding(

                                            padding:
                                                const EdgeInsets.only(
                                              bottom:
                                                  14,
                                            ),

                                            child: Row(

                                              children: [
                                                  GestureDetector(

                                                    onTap: () {

                                                      setState(() {

                                                        item.completada =
                                                            !item.completada;
                                                      });
                                                    },

                                                    child: Icon(

                                                      item.completada
                                                          ? Icons.check_box
                                                          : Icons.check_box_outline_blank,

                                                      size: 22,
                                                    ),
                                                  ),                                              

                                                const SizedBox(
                                                  width:
                                                      14,
                                                ),

                                                Expanded(

                                                  child:
                                                      Text(

                                                    item.texto,

                                                    style:
                                                        TextStyle(

                                                      fontSize:
                                                          16,

                                                      decoration: item.completada
                                                          ? TextDecoration.lineThrough
                                                          : null,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}