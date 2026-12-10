# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Crear tarea con título válido sin descripción ni fecha límite
  Dado un GestorTareas sin tareas almacenadas
  Cuando creo una tarea con título "Comprar leche" sin descripción y sin fecha límite
  Entonces la tarea se crea correctamente
  Y el estado de la tarea es "pendiente"
  Y la tarea tiene un identificador no vacío

Escenario: Crear dos tareas con el mismo título válido genera identificadores distintos
  Dado un GestorTareas sin tareas almacenadas
  Cuando creo una tarea con título "Comprar leche" sin descripción y sin fecha límite
  Y creo una segunda tarea con título "Comprar leche" sin descripción y sin fecha límite
  Entonces ambas tareas se crean correctamente
  Y los identificadores de las dos tareas son distintos

Escenario: Rechazar creación de tarea con título vacío
  Dado un GestorTareas sin tareas almacenadas
  Cuando intento crear una tarea con título ""
  Entonces la creación es rechazada
  Y el número de tareas almacenadas es 0

Escenario: Rechazar creación de tarea con título compuesto solo por espacios
  Dado un GestorTareas sin tareas almacenadas
  Cuando intento crear una tarea con título "   "
  Entonces la creación es rechazada
  Y el número de tareas almacenadas es 0

Escenario: Rechazar creación de tarea con título compuesto solo por tabulaciones y saltos de línea
  Dado un GestorTareas sin tareas almacenadas
  Cuando intento crear una tarea con título "\t\n\t"
  Entonces la creación es rechazada
  Y el número de tareas almacenadas es 0

Escenario: Rechazar creación de tarea con título null en el payload
  Dado un GestorTareas sin tareas almacenadas
  Cuando intento crear una tarea con payload {"titulo": null}
  Entonces la creación es rechazada
  Y el número de tareas almacenadas es 0
```

