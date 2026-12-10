# language: es
Característica: Funcionalidad del sistema

```gherkin
Escenario: Eliminar una tarea existente con id válido impide consultarla por id
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Comprar pan"
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.obtener(1)
Entonces la operación de eliminación finaliza con éxito
Y la consulta por id 1 devuelve el resultado "no encontrada"

Escenario: Una tarea eliminada no aparece en el listado completo
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene las tareas con id 1 "Comprar pan", id 2 "Llamar al médico" e id 3 "Pagar factura"
Cuando ejecuto gestor.eliminar(2)
Y ejecuto gestor.listar()
Entonces el listado contiene exactamente las tareas con id 1 y id 3
Y el listado no contiene ninguna tarea con id 2

Escenario: Una tarea eliminada no aparece en la búsqueda por texto que antes la incluía
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Comprar pan integral"
Y que el gestor contiene la tarea con id 2 titulada "Comprar leche"
Y que la búsqueda gestor.buscar("Comprar") devuelve las tareas con id 1 y id 2
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.buscar("Comprar")
Entonces el resultado de la búsqueda contiene únicamente la tarea con id 2
Y el resultado no contiene la tarea con id 1

Escenario: Una tarea eliminada no aparece al filtrar por su estado pendiente
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Revisar informe" en estado "pendiente"
Y que el gestor contiene la tarea con id 2 titulada "Enviar correo" en estado "pendiente"
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.filtrarPorEstado("pendiente")
Entonces el resultado contiene únicamente la tarea con id 2
Y el resultado no contiene la tarea con id 1

Escenario: Una tarea eliminada no aparece al filtrar por su estado completada
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Regar plantas" en estado "completada"
Y que el gestor contiene la tarea con id 2 titulada "Hacer compra" en estado "completada"
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.filtrarPorEstado("completada")
Entonces el resultado contiene únicamente la tarea con id 2
Y el resultado no contiene la tarea con id 1

Escenario: El contador total de tareas disminuye exactamente en 1 tras una eliminación válida
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene 3 tareas con ids 1, 2 y 3
Y que gestor.contar() devuelve 3
Cuando ejecuto gestor.eliminar(2)
Y ejecuto gestor.contar()
Entonces el contador devuelve 2

Escenario: Eliminar de nuevo una tarea ya eliminada devuelve error de tarea no existente
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Llamar a mamá"
Y que ejecuto gestor.eliminar(1) y finaliza con éxito
Cuando ejecuto gestor.eliminar(1) por segunda vez
Entonces la operación devuelve el error TareaNoExistenteError
Y el error incluye el id 1 en su mensaje

Escenario: Una tarea eliminada no aparece en resúmenes ni estadísticas agregadas
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 en estado "pendiente"
Y que el gestor contiene la tarea con id 2 en estado "completada"
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.resumen()
Y ejecuto gestor.estadisticas()
Entonces el resumen indica 0 tareas pendientes y 1 tarea completada
Y ninguna estadística incluye el id 1
Y el total de tareas en las estadísticas es 1

Escenario: Eliminar la primera tarea de una lista de tres no altera el orden ni el contenido de las restantes
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene las tareas en este orden: id 1 "Tarea A", id 2 "Tarea B" e id 3 "Tarea C"
Cuando ejecuto gestor.eliminar(1)
Y ejecuto gestor.listar()
Entonces el listado contiene en orden "Tarea B" y "Tarea C"
Y los ids de las tareas restantes son 2 y 3 sin cambios

Escenario: Eliminar la tarea del medio de una lista de tres deja intactas las de los extremos
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene las tareas en este orden: id 1 "Tarea A", id 2 "Tarea B" e id 3 "Tarea C"
Cuando ejecuto gestor.eliminar(2)
Y ejecuto gestor.listar()
Entonces el listado contiene en orden "Tarea A" y "Tarea C"
Y la tarea con id 1 conserva su título "Tarea A" y su estado original
Y la tarea con id 3 conserva su título "Tarea C" y su estado original

Escenario: Eliminar la última tarea de una lista de tres conserva las dos primeras con sus campos
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Tarea A", estado "pendiente" y fecha "2024-01-10"
Y que el gestor contiene la tarea con id 2 titulada "Tarea B", estado "completada" y fecha "2024-01-11"
Y que el gestor contiene la tarea con id 3 titulada "Tarea C", estado "pendiente" y fecha "2024-01-12"
Cuando ejecuto gestor.eliminar(3)
Y ejecuto gestor.listar()
Entonces la tarea con id 1 tiene título "Tarea A", estado "pendiente" y fecha "2024-01-10"
Y la tarea con id 2 tiene título "Tarea B", estado "completada" y fecha "2024-01-11"

Escenario: Eliminar una tarea completada no cambia el estado de las tareas pendientes
Dado un gestor de tareas GestorTareas vacío
Y que el gestor contiene la tarea con id 1 titulada "Cocinar" en estado "completada"
Y que el gestor contiene

