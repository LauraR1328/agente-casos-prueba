# language: es
Característica: Funcionalidad del sistema

```gherkin
# Supuestos de referencia (ajustar si el diseño real difiere):
#   - Longitud máxima del título en creación: 50 caracteres (tras recortar espacios).
#   - Longitud máxima de la descripción: 200 caracteres.
#   - Título: obligatorio, sin espacios al inicio/fin, no vacío ni solo espacios.
#   - Fecha límite: opcional en creación; no puede ser anterior a la fecha actual.
#   - Descripción: opcional en creación; la cadena vacía y el nulo se guardan como "sin descripción".
#   - Errores de validación: código VALIDACION_FALLIDA. Tarea inexistente: código TAREA_NO_ENCONTRADA.
#   - Tarea terminada: código TAREA_TERMINADA en cualquier edición.

Escenario: Editar título con un único carácter válido
  Dado que existe una tarea con id "T-001" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-001", titulo="A")
  Y consulto de nuevo la tarea "T-001" con gestor.obtener_tarea("T-001")
  Entonces la operación se completa sin errores
  Y el título de la tarea es "A"

Escenario: Editar título con exactamente el máximo de caracteres permitido
  Dado que existe una tarea con id "T-002" y título "Comprar pan"
  Y el título "T" seguido de 49 caracteres "x" tiene 50 caracteres
  Cuando ejecuto gestor.editar_tarea("T-002", titulo=ese título de 50 caracteres)
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-002" su título tiene 50 caracteres y es igual al enviado

Escenario: Rechazar edición de título con un carácter más que el máximo
  Dado que existe una tarea con id "T-003" y título "Comprar pan"
  Y el título de 51 caracteres "T" seguido de 50 caracteres "x" tiene 51 caracteres
  Cuando ejecuto gestor.editar_tarea("T-003", titulo=ese título de 51 caracteres)
  Entonces la operación devuelve un error VALIDACION_FALLIDA
  Y el mensaje indica que el título supera los 50 caracteres

Escenario: Rechazar edición de título con cadena vacía
  Dado que existe una tarea con id "T-004" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-004", titulo="")
  Entonces la operación devuelve un error VALIDACION_FALLIDA
  Y el mensaje indica que el título es obligatorio

Escenario: Rechazar edición de título compuesto solo por espacios en blanco
  Dado que existe una tarea con id "T-005" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-005", titulo="     ")
  Entonces la operación devuelve un error VALIDACION_FALLIDA
  Y el mensaje indica que el título es obligatorio

Escenario: Aplicar el mismo recorte de espacios que en creación al editar título
  Dado que existe una tarea con id "T-006" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-006", titulo="   Llamar al médico   ")
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-006" su título es "Llamar al médico" sin espacios al inicio ni al final

Escenario: Rechazar edición de título nulo
  Dado que existe una tarea con id "T-007" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-007", titulo=None)
  Entonces la operación devuelve un error VALIDACION_FALLIDA
  Y el mensaje indica que el título es obligatorio

Escenario: Editar título con caracteres especiales, emojis y Unicode válido
  Dado que existe una tarea con id "T-008" y título "Comprar pan"
  Cuando ejecuto gestor.editar_tarea("T-008", titulo="Reunión ñandú — café ☕ 🚀 日本語")
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-008" su título es "Reunión ñandú — café ☕ 🚀 日本語"

Escenario: Editar descripción con texto válido
  Dado que existe una tarea con id "T-009" y descripción "Versión inicial"
  Cuando ejecuto gestor.editar_tarea("T-009", descripcion="Revisar el informe trimestral")
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-009" su descripción es "Revisar el informe trimestral"

Escenario: Editar descripción con cadena vacía la borra
  Dado que existe una tarea con id "T-010" y descripción "Texto previo"
  Cuando ejecuto gestor.editar_tarea("T-010", descripcion="")
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-010" su descripción está vacía

Escenario: Editar descripción con valor nulo se trata como sin descripción
  Dado que existe una tarea con id "T-011" y descripción "Texto previo"
  Cuando ejecuto gestor.editar_tarea("T-011", descripcion=None)
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-011" su descripción está vacía

Escenario: Editar descripción con la longitud máxima permitida
  Dado que existe una tarea con id "T-012" y descripción "Texto previo"
  Y una descripción de exactamente 200 caracteres
  Cuando ejecuto gestor.editar_tarea("T-012", descripcion=esa descripción)
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-012" su descripción tiene 200 caracteres y es igual a la enviada

Escenario: Rechazar edición de descripción con un carácter más que el límite
  Dado que existe una tarea con id "T-013" y descripción "Texto previo"
  Y una descripción de 201 caracteres
  Cuando ejecuto gestor.editar_tarea("T-013", descripcion=esa descripción)
  Entonces la operación devuelve un error VALIDACION_FALLIDA
  Y el mensaje indica que la descripción supera los 200 caracteres

Escenario: Editar fecha límite con una fecha futura válida
  Dado que existe una tarea con id "T-014" sin fecha límite
  Y la fecha actual del sistema es "2025-06-10"
  Cuando ejecuto gestor.editar_tarea("T-014", fecha_limite="2025-06-20")
  Entonces la operación se completa sin errores
  Y al consultar la tarea "T-014" su fecha límite es "2025-06-20"

Escenario: Aceptar edición de fecha límite con la fecha de hoy
  Dado que existe una tarea con id "T-015" sin fecha límite
  Y la fecha actual del sistema es "2025-06-10"
  Cuando ejecuto gestor.editar_t

