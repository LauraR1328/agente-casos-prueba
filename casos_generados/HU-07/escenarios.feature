# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Incluye tareas que vencen en los extremos inicial y final del rango
  Dado un GestorTareas con las tareas:
    | titulo             | fecha_limite |
    | Entregar informe   | 2024-03-01   |
    | Revisar contrato   | 2024-03-07   |
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 2 tareas
  Y el resultado incluye la tarea "Entregar informe"
  Y el resultado incluye la tarea "Revisar contrato"

Escenario: Excluye una tarea que vence un día antes del límite inferior del rango
  Dado un GestorTareas con la tarea "Pagar factura" con fecha límite 2024-02-29
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 0 tareas
  Y el resultado no incluye la tarea "Pagar factura"

Escenario: Excluye una tarea que vence un día después del límite superior del rango
  Dado un GestorTareas con la tarea "Enviar propuesta" con fecha límite 2024-03-08
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 0 tareas
  Y el resultado no incluye la tarea "Enviar propuesta"

Escenario: Incluye una tarea cuando el rango es de un solo día y la tarea vence ese día
  Dado un GestorTareas con la tarea "Reunión de equipo" con fecha límite 2024-03-05
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-05", "2024-03-05")
  Entonces el resultado contiene 1 tarea
  Y el resultado incluye la tarea "Reunión de equipo"

Escenario: Incluye una tarea que vence el último día del rango a las 23:59
  Dado un GestorTareas con la tarea "Cerrar sprint" con fecha límite "2024-03-07T23:59:00"
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 1 tarea
  Y el resultado incluye la tarea "Cerrar sprint"

Escenario: Devuelve solo las tareas coincidentes sin duplicados ni omisiones cuando las tareas están desordenadas
  Dado un GestorTareas con las tareas almacenadas en este orden:
    | titulo          | fecha_limite |
    | Tarea A         | 2024-03-09   |
    | Tarea B         | 2024-03-03   |
    | Tarea C         | 2024-02-25   |
    | Tarea D         | 2024-03-07   |
    | Tarea E         | 2024-03-01   |
    | Tarea F         | 2024-03-15   |
    | Tarea G         | 2024-03-04   |
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 4 tareas
  Y el resultado contiene exactamente las tareas "Tarea B", "Tarea D", "Tarea E" y "Tarea G"
  Y el resultado no contiene tareas repetidas

Escenario: Incluye una tarea que vence el 29 de febrero en un rango de año bisiesto
  Dado un GestorTareas con la tarea "Entregar tesis" con fecha límite 2024-02-29
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-02-28", "2024-03-01")
  Entonces el resultado contiene 1 tarea
  Y el resultado incluye la tarea "Entregar tesis"

Escenario: Incluye una tarea que vence el 29 de febrero en un rango de año bisiesto futuro
  Dado un GestorTareas con la tarea "Renovar licencia" con fecha límite 2028-02-29
  Cuando consulto las tareas con obtener_tareas_por_rango("2028-02-28", "2028-03-01")
  Entonces el resultado contiene 1 tarea
  Y el resultado incluye la tarea "Renovar licencia"

Escenario: Incluye tareas que vencen en fechas de un rango que cruza el cambio de año
  Dado un GestorTareas con las tareas:
    | titulo              | fecha_limite |
    | Cierre fiscal       | 2024-12-31   |
    | Primer día del año  | 2025-01-01   |
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-12-30", "2025-01-02")
  Entonces el resultado contiene 2 tareas
  Y el resultado incluye la tarea "Cierre fiscal"
  Y el resultado incluye la tarea "Primer día del año"

Escenario: Incluye una tarea con fecha límite en el día inicial del rango con zona horaria distinta de UTC
  Dado un GestorTareas configurado con la zona horaria "America/Bogota" (UTC-5)
  Y un GestorTareas con la tarea "Preparar presentación" con fecha límite "2024-03-01T20:00:00-05:00"
  Cuando consulto las tareas con obtener_tareas_por_rango("2024-03-01", "2024-03-07")
  Entonces el resultado contiene 1 tarea
  Y el resultado incluye la tarea "Preparar presentación"
```

**Nota:** El último caso de prueba de la lista está truncado en tu mensaje ("…en zona horaria distinta a UTC, c"). He supuesto el escenario de la zona horaria `America/Bogota` (UTC-5) para que quede completo; si el caso original es otro (por ejemplo, otra zona horaria o una fecha distinta en el borde), indícamelo y lo ajusto. Además, la lista de casos parece continuar, pero no llegó completa, así que no he generado escenarios para ella.

