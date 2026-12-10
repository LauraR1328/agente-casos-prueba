# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Filtrar por pendiente devuelve solo las tareas pendientes
  Dado un GestorTareas que contiene las tareas:
    | id | titulo           | estado     |
    | 1  | Redactar informe | pendiente  |
    | 2  | Revisar código   | en curso   |
    | 3  | Enviar factura   | completada |
    | 4  | Llamar cliente   | pendiente  |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("pendiente")
  Entonces el resultado contiene exactamente las tareas con id 1 y 4
  Y el resultado no contiene las tareas con id 2 y 3

Escenario: Filtrar por un estado que tiene una sola tarea devuelve exactamente esa tarea
  Dado un GestorTareas que contiene las tareas:
    | id | titulo         | estado     |
    | 1  | Revisar código | en curso   |
    | 2  | Enviar factura | completada |
    | 3  | Llamar cliente | pendiente  |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("en curso")
  Entonces el resultado contiene exactamente 1 tarea
  Y la tarea del resultado tiene id 1

Escenario: Filtrar cuando todas las tareas comparten el mismo estado devuelve la lista completa
  Dado un GestorTareas que contiene las tareas:
    | id | titulo | estado    |
    | 1  | T1     | pendiente |
    | 2  | T2     | pendiente |
    | 3  | T3     | pendiente |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("pendiente")
  Entonces el resultado contiene exactamente 3 tareas
  Y el resultado contiene las tareas con id 1, 2 y 3

Escenario: Filtrar cuando una tarea duplicada tiene el mismo estado devuelve ambas copias
  Dado un GestorTareas que contiene las tareas:
    | id | titulo          | estado     |
    | 1  | Revisar código  | en curso   |
    | 2  | Revisar código  | en curso   |
    | 3  | Enviar factura  | completada |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("en curso")
  Entonces el resultado contiene exactamente 2 tareas
  Y el resultado contiene las tareas con id 1 y 2

Escenario: Filtrar por el primer estado de la enumeración devuelve solo sus tareas
  Dado la enumeración EstadoTarea define los estados en el orden "pendiente", "en curso", "completada"
  Y un GestorTareas que contiene las tareas:
    | id | titulo | estado     |
    | 1  | T1     | pendiente  |
    | 2  | T2     | en curso   |
    | 3  | T3     | completada |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado(EstadoTarea.valores()[0])
  Entonces el resultado contiene exactamente las tareas con id 1
  Y el resultado no contiene las tareas con id 2 y 3

Escenario: Filtrar por el último estado de la enumeración devuelve solo sus tareas
  Dado la enumeración EstadoTarea define los estados en el orden "pendiente", "en curso", "completada"
  Y un GestorTareas que contiene las tareas:
    | id | titulo | estado     |
    | 1  | T1     | pendiente  |
    | 2  | T2     | en curso   |
    | 3  | T3     | completada |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado(EstadoTarea.valores()[-1])
  Entonces el resultado contiene exactamente las tareas con id 3
  Y el resultado no contiene las tareas con id 1 y 2

Escenario: Filtrar una lista de 10000 tareas donde una coincide devuelve únicamente esa tarea
  Dado un GestorTareas que contiene 9999 tareas con estado "completada" y 1 tarea con id 5000 y estado "pendiente"
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("pendiente")
  Entonces el resultado contiene exactamente 1 tarea
  Y la tarea del resultado tiene id 5000

Escenario: Tras cambiar una tarea de pendiente a completada, filtrar por pendiente ya no la incluye
  Dado un GestorTareas que contiene las tareas:
    | id | titulo         | estado    |
    | 1  | Llamar cliente | pendiente |
    | 2  | Revisar código | pendiente |
  Cuando cambio el estado de la tarea con id 1 a "completada"
  Y ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("pendiente")
  Entonces el resultado contiene exactamente 1 tarea
  Y el resultado no contiene la tarea con id 1

Escenario: Filtrar sobre una lista de tareas vacía con un estado válido devuelve una lista vacía
  Dado un GestorTareas que contiene 0 tareas
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("pendiente")
  Entonces el resultado es una lista vacía

Escenario: Filtrar por un estado válido que ninguna tarea tiene devuelve lista vacía y no null ni error
  Dado un GestorTareas que contiene las tareas:
    | id | titulo         | estado     |
    | 1  | Llamar cliente | pendiente  |
    | 2  | Enviar factura | completada |
  Cuando ejecuto gestor_tareas.GestorTareas.filtrar_por_estado("en curso")
  Entonces el resultado es una lista vacía
  Y el resultado no es null
  Y no

