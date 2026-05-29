class TodoModel {

  final int id;

  final String titulo;

  final bool completada;

  TodoModel({

    required this.id,

    required this.titulo,

    required this.completada,
  });

  factory TodoModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return TodoModel(

      id: json['id'],

      titulo: json['titulo'],

      completada: json['completada'],
    );
  }
}

class TodoItem {

  final int? id;

  final String texto;

  bool completada;

  TodoItem({

    this.id,

    required this.texto,

    required this.completada,
  });

  factory TodoItem.fromJson(
    Map<String, dynamic> json,
  ) {

    return TodoItem(

      id: json['id'],

      texto: json['texto'],

      completada: json['completada'],
    );
  }

  Map<String, dynamic> toJson() {

    return {

      'texto': texto,

      'completada': completada,
    };
  }
}

class TodoList {

  final int? id;

  final String titulo;

  final String etiqueta;

  final bool pinned;

  final String? createdAt;

  bool expanded;

  final List<TodoItem> items;

  TodoList({

    this.id,

    required this.titulo,

    required this.etiqueta,

    required this.pinned,

    required this.items,

    this.createdAt,

    this.expanded = false,
  });

  factory TodoList.fromJson(
    Map<String, dynamic> json,
  ) {

    return TodoList(

      id: json['id'],

      titulo: json['titulo'],

      etiqueta: json['etiqueta'] ?? '',

      pinned: json['pinned'] ?? false,

      createdAt: json['created_at'],

      items: (json['items'] as List)
          .map(
            (item) => TodoItem.fromJson(item),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {

    return {

      'titulo': titulo,

      'etiqueta': etiqueta,

      'pinned': pinned,

      'items': items
          .map(
            (item) => item.toJson(),
          )
          .toList(),
    };
  }
}