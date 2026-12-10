"""Pruebas unitarias generadas por el agente - Como usuario."""
from datetime import date, timedelta
import pytest
from gestor_tareas import (
    GestorTareas,
    EstadoTarea,
    ErrorValidacion,
    TareaNoEncontrada,
    OperacionNoPermitida,
)

HOY = date(2026, 11, 1)


@pytest.fixture
def gestor():
    return GestorTareas(hoy=lambda: HOY)

# CA1
def test_pendiente_con_responsable_pasa_a_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    assert gestor.obtener_tarea(tarea.id).estado == "en progreso"


# CA1
def test_en_progreso_pasa_a_terminada(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "terminada")
    assert gestor.obtener_tarea(tarea.id).estado == "terminada"


# CA1
def test_en_progreso_pasa_a_pendiente(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "pendiente")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA2
def test_pendiente_a_terminada_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(OperacionNoPermitida):
        gestor.cambiar_estado(tarea.id, "terminada")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA3
def test_terminada_a_pendiente_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "terminada")
    with pytest.raises(OperacionNoPermitida):
        gestor.cambiar_estado(tarea.id, "pendiente")
    assert gestor.obtener_tarea(tarea.id).estado == "terminada"


# CA3
def test_terminada_a_en_progreso_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "terminada")
    with pytest.raises(OperacionNoPermitida):
        gestor.cambiar_estado(tarea.id, "en progreso")
    assert gestor.obtener_tarea(tarea.id).estado == "terminada"


# CA3
def test_terminada_a_terminada_no_modifica_la_tarea(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "terminada")
    antes = gestor.obtener_tarea(tarea.id)
    estado_antes, responsable_antes = antes.estado, antes.responsable
    with pytest.raises(OperacionNoPermitida):
        gestor.cambiar_estado(tarea.id, "terminada")
    despues = gestor.obtener_tarea(tarea.id)
    assert despues.estado == estado_antes == "terminada"
    assert despues.responsable == responsable_antes


# CA4
def test_pendiente_sin_responsable_no_pasa_a_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en progreso")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA4
def test_responsable_cadena_vacia_no_permite_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en progreso")


# CA4
def test_responsable_solo_espacios_no_permite_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="   ")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en progreso")


# CA4
def test_responsable_null_no_permite_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable=None)
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en progreso")


# CA1, CA4
def test_en_progreso_sin_responsable_no_puede_volver_a_en_progreso(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    gestor.cambiar_estado(tarea.id, "en progreso")
    gestor.cambiar_estado(tarea.id, "pendiente")
    gestor.asignar_responsable(tarea.id, None)
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en progreso")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA5
def test_estado_desconocido_bloqueada_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "bloqueada")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA5
def test_estado_cadena_vacia_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA5
def test_estado_null_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, None)
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA5
def test_estado_en_mayusculas_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "EN PROGRESO")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA5
def test_estado_con_espacios_alrededor_se_rechaza(gestor):
    # Supuesto: no se normaliza; verificar contra la especificación
    tarea = gestor.crear_tarea("Tarea A", responsable="Ana")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, " en progreso ")
    assert gestor.obtener_tarea(tarea.id).estado == "pendiente"


# CA1
def test_pendiente_a_pendiente_no_es_transicion_valida(gestor):
    tarea = gestor.crear
