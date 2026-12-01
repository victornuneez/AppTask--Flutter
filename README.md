# AppTask Flutter

**[▶ Probar AppTask en el navegador](https://victornuneez.github.io/AppTask--Flutter/)**

> La demo web puede abrirse desde el celular sin instalar un APK. Las tareas se guardan localmente en ese navegador; no se sincronizan entre dispositivos.

Aplicación móvil desarrollada en **Flutter** que combina un gestor de tareas con una sección de frases motivacionales, pensada para ayudar al usuario a organizar su día y mantenerse inspirado.

---

## Características principales

- **Pantalla de bienvenida** con saludo dinámico según la hora del día (buenos días / buenas tardes / buenas noches) y fondo que cambia de color según el momento del día.
- **Lista de tareas**: creación, edición, eliminación y marcado de tareas como completadas.
- **Ordenamiento automático**: las tareas pendientes se muestran antes que las completadas.
- **Estadísticas rápidas**: total de tareas, completadas e incompletas, visibles en la parte inferior de la pantalla.
- **Detalle de tarea**: pantalla dedicada para ver título y descripción de cada tarea.
- **Persistencia local** de las tareas usando `SharedPreferences`, para recuperar las tareas al volver a abrir la app, siempre que los datos permanezcan disponibles.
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

## Arquitectura y persistencia de datos

```mermaid
flowchart TD
    U[TaskListScreen] --> T[Task]
    T --> S[TaskStorage]
    S --> J[Serialización JSON]
    J --> P[SharedPreferences]
    P --> S
    S --> U
```


Las tareas se almacenan localmente con `shared_preferences`, serializadas como JSON:

- `TaskStorage.saveTasks()` — convierte la lista de `Task` a JSON y la guarda.
- `TaskStorage.getTasks()` — recupera el JSON guardado y lo convierte de vuelta a una lista de `Task`.

`TaskStorage.saveTasks()` guarda la lista completa como JSON bajo la clave `tasks` y comprueba el resultado de `setString`. `TaskListScreen` actualiza su estado visual únicamente cuando el guardado finaliza correctamente. La bandera `_saving` impide iniciar otra escritura desde esa instancia de la pantalla mientras hay una operación en curso; no es una cola ni un bloqueo global del almacenamiento. Si falla la lectura o la deserialización, esa pantalla bloquea las modificaciones para evitar sobrescribir los datos existentes. El ordenamiento conserva la lista original. La edición precarga los datos y mantiene el estado completado.

Las tareas normalmente se conservan entre reinicios, pero SharedPreferences no garantiza que una escritura haya llegado de forma durable al almacenamiento físico al retornar. Los datos también pueden perderse por desinstalación, borrado de datos o fallos del dispositivo. No existe sincronización ni respaldo remoto.

---

## Instalación y ejecución

### Requisitos previos
- Tener instalado [Flutter SDK](https://docs.flutter.dev/get-started/install) con Dart compatible con ^3.12.2.
- Tener configurado un emulador (Android/iOS) o un dispositivo físico conectado.

### Pasos

```bash
# 1. Clonar el repositorio
git clone https://github.com/victornuneez/AppTask--Flutter.git
cd AppTask--Flutter

# 2. Instalar las dependencias
flutter pub get

# 3. Verificar que el entorno esté correctamente configurado
flutter doctor

# 4. Ejecutar la app
flutter run
```

### Ejecutar en el navegador

```bash
flutter run -d chrome
```

### Publicación en GitHub Pages

El workflow `.github/workflows/pages.yml` instala Flutter estable, resuelve las dependencias, ejecuta las pruebas y genera el sitio estático:

```bash
flutter build web --release --base-href /AppTask--Flutter/
```

Seleccionar Settings > Pages > Build and deployment > Source > GitHub Actions. El despliegue se realiza desde main después de una compilación exitosa.

URL prevista: https://victornuneez.github.io/AppTask--Flutter/ (disponible después del despliegue exitoso).

En la versión web las tareas se guardan mediante SharedPreferences en el almacenamiento local del navegador. No se sincronizan entre dispositivos o navegadores; pueden perderse al borrar los datos del sitio. No requiere backend.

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

## Verificación

```bash
flutter analyze
flutter test
```

Las pruebas incluyen navegación inicial, persistencia simulada, ordenamiento y validación del modelo. Comprobar manualmente la creación, edición (incluidas tareas completadas), eliminación, cambios rápidos, reapertura y formularios en pantallas pequeñas.

## Limitaciones

Proyecto académico local. No incorpora backend, cuentas, sincronización, notificaciones ni base de datos remota. SharedPreferences no garantiza persistencia durable para datos críticos. La compatibilidad depende del dispositivo y de Flutter/Dart. Las frases y sus atribuciones son datos locales de ejemplo.

## Autor

Victor Nunez

