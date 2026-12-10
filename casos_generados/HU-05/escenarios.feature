# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Cambio de pendiente a en progreso con responsable asignado
  Dado un GestorTareas con la tarea "T-01" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-01" a "en progreso"
  Entonces el cambio es aceptado
  Y el estado de la tarea "T-01" es "en progreso"

Escenario: Cambio de en progreso a terminada
  Dado un GestorTareas con la tarea "T-02" en estado "en progreso" y responsable "Luis"
  Cuando el usuario cambia el estado de la tarea "T-02" a "terminada"
  Entonces el cambio es aceptado
  Y el estado de la tarea "T-02" es "terminada"

Escenario: Cambio de en progreso a pendiente
  Dado un GestorTareas con la tarea "T-03" en estado "en progreso" y responsable "Marta"
  Cuando el usuario cambia el estado de la tarea "T-03" a "pendiente"
  Entonces el cambio es aceptado
  Y el estado de la tarea "T-03" es "pendiente"

Escenario: Rechazo de cambio de pendiente a terminada
  Dado un GestorTareas con la tarea "T-04" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-04" a "terminada"
  Entonces el cambio es rechazado con un error de transición no permitida
  Y el estado de la tarea "T-04" es "pendiente"

Escenario: Rechazo de cambio de terminada a pendiente
  Dado un GestorTareas con la tarea "T-05" en estado "terminada" y responsable "Luis"
  Cuando el usuario cambia el estado de la tarea "T-05" a "pendiente"
  Entonces el cambio es rechazado con un error de transición no permitida
  Y el estado de la tarea "T-05" es "terminada"

Escenario: Rechazo de cambio de terminada a en progreso
  Dado un GestorTareas con la tarea "T-06" en estado "terminada" y responsable "Luis"
  Cuando el usuario cambia el estado de la tarea "T-06" a "en progreso"
  Entonces el cambio es rechazado con un error de transición no permitida
  Y el estado de la tarea "T-06" es "terminada"

Escenario: Una tarea terminada no cambia al asignarle el mismo estado terminada
  Dado un GestorTareas con la tarea "T-07" en estado "terminada" y responsable "Luis"
  Cuando el usuario cambia el estado de la tarea "T-07" a "terminada"
  Entonces el cambio no produce modificaciones en la tarea "T-07"
  Y el estado de la tarea "T-07" es "terminada"

Escenario: Rechazo de cambio a en progreso de pendiente sin responsable
  Dado un GestorTareas con la tarea "T-08" en estado "pendiente" y sin responsable
  Cuando el usuario cambia el estado de la tarea "T-08" a "en progreso"
  Entonces el cambio es rechazado con un error de responsable requerido
  Y el estado de la tarea "T-08" es "pendiente"

Escenario: Rechazo de cambio a en progreso con responsable vacío
  Dado un GestorTareas con la tarea "T-09" en estado "pendiente" y responsable ""
  Cuando el usuario cambia el estado de la tarea "T-09" a "en progreso"
  Entonces el cambio es rechazado con un error de responsable requerido
  Y el estado de la tarea "T-09" es "pendiente"

Escenario: Rechazo de cambio a en progreso con responsable compuesto solo por espacios
  Dado un GestorTareas con la tarea "T-10" en estado "pendiente" y responsable "   "
  Cuando el usuario cambia el estado de la tarea "T-10" a "en progreso"
  Entonces el cambio es rechazado con un error de responsable requerido
  Y el estado de la tarea "T-10" es "pendiente"

Escenario: Rechazo de cambio a en progreso con responsable null
  Dado un GestorTareas con la tarea "T-11" en estado "pendiente" y responsable null
  Cuando el usuario cambia el estado de la tarea "T-11" a "en progreso"
  Entonces el cambio es rechazado con un error de responsable requerido
  Y el estado de la tarea "T-11" es "pendiente"

Escenario: Rechazo de reinicio a en progreso tras eliminar el responsable de una tarea en progreso
  Dado un GestorTareas con la tarea "T-12" en estado "en progreso" y responsable "Ana"
  Y el responsable de la tarea "T-12" es eliminado
  Cuando el usuario cambia el estado de la tarea "T-12" a "pendiente"
  Entonces el cambio es aceptado
  Y el estado de la tarea "T-12" es "pendiente"
  Cuando el usuario cambia el estado de la tarea "T-12" a "en progreso"
  Entonces el cambio es rechazado con un error de responsable requerido
  Y el estado de la tarea "T-12" es "pendiente"

Escenario: Rechazo de estado desconocido "bloqueada"
  Dado un GestorTareas con la tarea "T-13" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-13" a "bloqueada"
  Entonces el cambio es rechazado con un error de estado desconocido
  Y el estado de la tarea "T-13" es "pendiente"

Escenario: Rechazo de estado vacío
  Dado un GestorTareas con la tarea "T-14" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-14" a ""
  Entonces el cambio es rechazado con un error de estado desconocido
  Y el estado de la tarea "T-14" es "pendiente"

Escenario: Rechazo de estado null
  Dado un GestorTareas con la tarea "T-15" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-15" a null
  Entonces el cambio es rechazado con un error de estado desconocido
  Y el estado de la tarea "T-15" es "pendiente"

Escenario: Rechazo de estado con mayúsculas distintas "EN PROGRESO"
  Dado un GestorTareas con la tarea "T-16" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-16" a "EN PROGRESO"
  Entonces el cambio es rechazado con un error de estado desconocido
  Y el estado de la tarea "T-16" es "pendiente"

Escenario: Rechazo de estado con espacios sobrantes " en progreso "
  Dado un GestorTareas con la tarea "T-17" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-17" a " en progreso "
  Entonces el cambio es rechazado con un error de estado desconocido
  Y el estado de la tarea "T-17" es "pendiente"

Escenario: Cambio de pendiente a pendiente no produce transición
  Dado un GestorTareas con la tarea "T-18" en estado "pendiente" y responsable "Ana"
  Cuando el usuario cambia el estado de la tarea "T-18" a "pendiente"
  Entonces el cambio no es una transición válida
  Y el estado de la tarea "T-18" es "pendiente"

Escenario: Cambio de en progreso a en progreso no produce transición
  Dado un GestorTareas con la tarea "T-19" en estado "en progreso" y responsable "Luis"
  Cuando el usuario cambia el estado de la tarea "T-19" a "en progreso"
  Entonces el cambio no es una transición válida
  Y el estado de la tarea "T-19" es "en progreso"
```

**Notas:**
- Los casos de error se expresan de forma genérica ("error de transición no permitida", "

