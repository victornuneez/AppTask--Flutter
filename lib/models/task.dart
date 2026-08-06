class Task {
  String title;
  String description;

  Task({
    required this.title,
    required this.description,
  });

  // Crea una representacion de los datos de una tarea que otros sistemas puedan entender.(Datos almacenables)
  // Map estructura de datos de dart que almacena datos en pares de clave y valor.
  Map<
    String, // Indica que la clave sera un string
    dynamic // Indica que el valor puede ser cualquier tipo.
  >
  toMap() {
    return {
      'title': title,
      'description': description,
    };
  }

  // Un constructor factory permite controlar como se crea un objeto.
  // Convierte datos guardados nuevamente en objetos.
  factory Task.fromMap(
    Map<
      String, // Parametro, es el Map que viene de Sharedpreference
      dynamic
    >
    map,
  ) {
    return Task(
      title: map['title']!, // Los operadores "!" le dicen a dar que los valores existen y no seran null.
      description: map['description']!,
    );
  }
}
