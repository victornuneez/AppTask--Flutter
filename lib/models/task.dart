class Task {
  String title;
  String description;
  bool isCompleted;

  Task({
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  // Funcion que hace la conversion del objeto Task a una estrutura de datos simple Map para facilitar el proceso de guardar una tarea en SharedPreference.
  
  Map<
    String,
    dynamic
  >
  toMap() {
    return {
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }

  // Funcion que conversiona un Map a un objeto Task de nuevo, para volver a utilizar el objeto Task en la app.
  factory Task.fromMap(
    Map<
      String,
      dynamic
    >
    map,
  ) {
    return Task(
      title: map['title']!, // Los operadores "!" le dicen a dar que los valores existen y no seran null.
      description: map['description']!,
      isCompleted: map['isCompleted'],
    );
  }
}
