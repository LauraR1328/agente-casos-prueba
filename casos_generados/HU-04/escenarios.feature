# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Guardar el responsable eliminando espacios sobrantes al inicio y al final
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "  Ana López  ")
  Entonces el responsable de "T1" es "Ana López"
  Y el nombre guardado no tiene espacios al inicio ni al final

Escenario: Conservar el espacio interno del nombre del responsable
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "Juan  Pérez")
  Entonces el responsable de "T1" es "Juan  Pérez"
  Y el nombre guardado contiene exactamente dos espacios entre "Juan" y "Pérez"

Escenario: Eliminar tabulaciones y saltos de línea al inicio y al final del nombre
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "\tMaría\n")
  Entonces el responsable de "T1" es "María"
  Y el nombre guardado no contiene tabulaciones ni saltos de línea

Escenario: Aceptar un responsable de un solo carácter
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "A")
  Entonces el responsable de "T1" es "A"
  Y la operación no devuelve ningún error

Escenario: Guardar completo un nombre de 255 caracteres
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Y una cadena "nombre255" de exactamente 255 caracteres sin espacios sobrantes
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", nombre255)
  Entonces el responsable de "T1" tiene una longitud de 255 caracteres
  Y el responsable de "T1" es igual a nombre255

Escenario: Rechazar un nombre de 256 caracteres con error de validación
  Dado que gestor_tareas contiene una tarea "T1" creada con título "Revisar informe" y sin responsable
  Y una cadena "nombre256" de exactamente 256 caracteres sin espacios sobrantes
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", nombre256)
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable supera los 255 caracteres"
  Y la tarea "T1" no tiene responsable asignado

Escenario: Rechazar un responsable de cadena vacía y conservar el anterior
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "")
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable no puede estar vacío"
  Y el responsable de "T1" sigue siendo "Ana"

Escenario: Rechazar un responsable compuesto solo por espacios sin modificar la tarea
  Dado que gestor_tareas contiene una tarea "T1" con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "   ")
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable no puede estar vacío"
  Y la tarea "T1" no tiene responsable asignado
  Y la tarea "T1" conserva su título "Revisar informe"

Escenario: Rechazar un responsable compuesto por espacios en blanco distintos como nombre vacío
  Dado que gestor_tareas contiene una tarea "T1" con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "\t\n ")
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable no puede estar vacío"
  Y la tarea "T1" no tiene responsable asignado

Escenario: Rechazar un responsable null con error controlado sin lanzar excepción
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", null)
  Entonces la operación devuelve un error controlado con mensaje "El nombre del responsable es obligatorio"
  Y no se lanza ninguna excepción no tratada
  Y el responsable de "T1" sigue siendo "Ana"

Escenario: Rechazar una petición sin el campo responsable con error de validación
  Dado que gestor_tareas contiene una tarea "T1" con título "Revisar informe" y sin responsable
  Cuando el usuario envía una petición de asignación para "T1" sin el campo "responsable"
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable es obligatorio"
  Y la tarea "T1" no tiene responsable asignado

Escenario: Reasignar una tarea reemplaza a Ana por Luis como único responsable
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "Luis")
  Entonces el responsable de "T1" es "Luis"
  Y la lista de responsables de "T1" contiene exactamente 1 elemento
  Y "Ana" no aparece entre los responsables de "T1"

Escenario: Reasignar el mismo responsable no genera duplicados
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "Ana")
  Entonces el responsable de "T1" es "Ana"
  Y la lista de responsables de "T1" contiene exactamente 1 elemento

Escenario: Reasignar con espacios sobrantes reemplaza a Ana por Luis sin espacios
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "  Luis  ")
  Entonces el responsable de "T1" es "Luis"
  Y "Ana" no aparece entre los responsables de "T1"

Escenario: Una reasignación fallida por nombre vacío mantiene al responsable anterior
  Dado que gestor_tareas contiene una tarea "T1" con responsable "Ana"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("T1", "   ")
  Entonces la operación devuelve un error de validación con mensaje "El nombre del responsable no puede estar vacío"
  Y el responsable de "T1" sigue siendo "Ana"

Escenario: Asignar responsable a un ID inexistente informa error sin crear tareas
  Dado que gestor_tareas contiene 1 tarea con ID "T1"
  Cuando el usuario ejecuta GestorTareas.asignarResponsable(9999, "Ana")
  Entonces la operación devuelve un error con mensaje "Tarea no encontrada"
  Y el número total de tareas sigue siendo 1

Escenario: Asignar responsable a un ID igual a 0 o negativo informa tarea no existente
  Dado que gestor_tareas contiene una tarea "T1" con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable(0, "Ana")
  Entonces la operación devuelve un error con mensaje "Tarea no encontrada"
  Y cuando el usuario ejecuta GestorTareas.asignarResponsable(-1, "Ana") la operación devuelve un error con mensaje "Tarea no encontrada"

Escenario: Asignar responsable con un ID de formato no válido devuelve error controlado
  Dado que gestor_tareas contiene una tarea "T1" con título "Revisar informe" y sin responsable
  Cuando el usuario ejecuta GestorTareas.asignarResponsable("abc", "Ana")
  Entonces la operación devuelve un error controlado con mensaje "El ID de tarea no

