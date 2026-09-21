# AppTask Flutter

Aplicación móvil desarrollada en **Flutter** que combina un gestor de tareas con una sección de frases motivacionales, pensada para ayudar al usuario a organizar su día y mantenerse inspirado.

---

## Características principales

- **Pantalla de bienvenida** con saludo dinámico según la hora del día (buenos días / buenas tardes / buenas noches) y fondo que cambia de color según el momento del día.
- **Lista de tareas**: creación, edición, eliminación y marcado de tareas como completadas.
- **Ordenamiento automático**: las tareas pendientes se muestran antes que las completadas.
- **Estadísticas rápidas**: total de tareas, completadas e incompletas, visibles en la parte inferior de la pantalla.
- **Detalle de tarea**: pantalla dedicada para ver título y descripción de cada tarea.
- **Persistencia local** de las tareas usando `SharedPreferences`, por lo que no se pierden al cerrar la app.
- **Frases motivacionales**: pantalla con frases aleatorias (tomadas de una lista predefinida) y botón para refrescar.
- **Navegación** entre pantallas mediante `Navigator` de Flutter.

---

## Tecnologías utilizadas

- **[Flutter](https://flutter.dev/)** — Framework principal para UI multiplataforma (Android / iOS).
- **[Dart](https://dart.dev/)** — Lenguaje de programación.
- **shared_preferences** — Persistencia de datos local.

---

## Estructura del proyecto

```
lib/
├── data/
│   └── motivational_list_phrases.dart   # Lista predefinida de frases motivacionales
├── models/
│   ├── motivational_phrase.dart         # Modelo de una frase motivacional
│   └── task.dart                        # Modelo de una tarea (con toMap/fromMap)
├── screens/
│   ├── phrases_screen.dart              # Pantalla de frases motivacionales
│   ├── task_details_screen.dart         # Pantalla de detalle de una tarea
│   ├── task_list_screen.dart            # Pantalla de lista de tareas
│   └── welcome_screen.dart              # Pantalla de bienvenida
├── services/
│   ├── background_app_color.dart        # Color de fondo según la hora del día
│   ├── number_task.dart                 # Cálculo de totales (total/completadas/incompletas)
│   ├── order_task_list.dart             # Ordenamiento de tareas (pendientes primero)
│   ├── phrase_service.dart              # Selección de frase aleatoria
│   ├── task_storage.dart                # Guardado y lectura de tareas (SharedPreferences)
│   └── welcome_gretting.dart            # Saludo según la hora del día
├── utils/
│   └── app_colors.dart                  # Paleta de colores de la app
├── widgets/
│   └── task_card.dart                   # Card reutilizable para representar una tarea
└── main.dart                            # Punto de entrada de la aplicación
```

---

## Flujo de navegación

```
WelcomeScreen
   ├──> TaskListScreen ──> TaskDetailScreen
   └──> MotivationScreen
```

- Desde **WelcomeScreen** se puede ir a **Mis tareas** o a **Frases del día**.
- Desde **TaskListScreen**, al tocar una tarea se navega a **TaskDetailScreen** con sus datos.

---

## Pantallas

### 1. Bienvenida (`welcome_screen.dart`)
Saluda al usuario según la hora del día y ofrece acceso a la lista de tareas y a las frases motivacionales.

### 2. Lista de tareas (`task_list_screen.dart`)
- Botón flotante (`FloatingActionButton`) para agregar una nueva tarea mediante un formulario con validación.
- Cada tarea se muestra en una `TaskCard` con:
  - Checkbox para marcarla como completada.
  - Ícono de editar (abre un diálogo para modificar título y descripción).
  - Ícono de papelera para eliminarla.
- Barra inferior con el total de tareas, completadas e incompletas.

### 3. Detalle de tarea (`task_details_screen.dart`)
Muestra el título y la descripción completa de la tarea seleccionada.

### 4. Frases motivacionales (`phrases_screen.dart`)
Muestra una frase aleatoria con su autor, tomada de una lista local (`motivational_list_phrases.dart`), y permite refrescarla con un botón.

---

## Persistencia de datos

Las tareas se almacenan localmente con `shared_preferences`, serializadas como JSON:

- `TaskStorage.saveTasks()` — convierte la lista de `Task` a JSON y la guarda.
- `TaskStorage.getTasks()` — recupera el JSON guardado y lo convierte de vuelta a una lista de `Task`.

De esta forma, las tareas persisten aunque la app se cierre o el dispositivo se reinicie.

---

## Instalación y ejecución

### Requisitos previos
- Tener instalado [Flutter SDK](https://docs.flutter.dev/get-started/install).
- Tener configurado un emulador (Android/iOS) o un dispositivo físico conectado.

### Pasos

```bash
# 1. Clonar el repositorio
git clone <URL_DEL_REPOSITORIO>
cd apptask_flutter

# 2. Instalar las dependencias
flutter pub get

# 3. Verificar que el entorno esté correctamente configurado
flutter doctor

# 4. Ejecutar la app
flutter run
```

### Generar build para dispositivos reales

**Android:**
```bash
flutter build apk --release
```

**iOS** (requiere macOS y Xcode):
```bash
flutter build ios --release
```

---

## Dependencias principales (`pubspec.yaml`)

- `flutter`
- `shared_preferences`

---

## Limitaciones

La compatibilidad concreta depende del dispositivo y de la versión de Flutter/Dart indicada en `pubspec.yaml`.

## Autor

Victor Nunez

