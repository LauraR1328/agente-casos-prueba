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
def test_crear_tarea_sin_descripcion_ni_fecha_queda_pendiente_con_id(gestor):
    tarea = gestor.crear_tarea(titulo="Comprar leche")
    assert tarea.estado == "pendiente"
    assert tarea.id is not None
    assert str(tarea.id).strip() != ""


# CA1
def test_crear_dos_tareas_mismo_titulo_generan_ids_distintos(gestor):
    t1 = gestor.crear_tarea(titulo="Comprar leche")
    t2 = gestor.crear_tarea(titulo="Comprar leche")
    assert t1.id != t2.id
    assert len(gestor.listar_tareas()) == 2


# CA2
def test_crear_tarea_con_titulo_vacio_se_rechaza_y_no_persiste(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo="")
    assert len(gestor.listar_tareas()) == 0


# CA2
def test_crear_tarea_con_titulo_solo_espacios_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo="   ")
    assert len(gestor.listar_tareas()) == 0


# CA2
def test_crear_tarea_con_titulo_solo_tabulaciones_y_saltos_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo="\t\n\t")
    assert len(gestor.listar_tareas()) == 0


# CA2
def test_crear_tarea_con_titulo_none_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo=None)
    assert len(gestor.listar_tareas()) == 0


# CA2
def test_crear_tarea_sin_argumento_titulo_se_rechaza(gestor):
    with pytest.raises((ErrorValidacion, TypeError)):
        gestor.crear_tarea(descripcion="sin titulo")
    assert len(gestor.listar_tareas()) == 0


# CA3
def test_crear_tarea_con_titulo_de_101_caracteres_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo="a" * 101)
    assert len(gestor.listar_tareas()) == 0


# CA3
def test_crear_tarea_con_titulo_de_100_caracteres_es_valido(gestor):
    tarea = gestor.crear_tarea(titulo="a" * 100)
    assert len(tarea.titulo) == 100
    assert tarea.estado == "pendiente"


# CA4
def test_crear_tarea_con_fecha_limite_anterior_a_hoy_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.crear_tarea(titulo="Tarea vencida", fecha_limite=date(2026, 10, 31))
    assert len(gestor.listar_tareas()) == 0


# CA5
def test_crear_tarea_con_fecha_limite_igual_a_hoy_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Vence hoy", fecha_limite=date(2026, 11, 1))
    assert tarea.fecha_limite == date(2026, 11, 1)


# CA5
def test_crear_tarea_con_fecha_limite_posterior_a_hoy_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Vence mañana", fecha_limite=date(2026, 11, 2))
    assert tarea.fecha_limite == date(2026, 11, 2)


# CA5
def test_crear_tarea_sin_fecha_limite_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Sin fecha", fecha_limite=None)
    assert tarea.fecha_limite is None
    assert tarea.estado == "pendiente"


# CA1
def test_transicion_pendiente_a_en_progreso_con_responsable_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea con responsable")
    gestor.asignar_responsable(tarea.id, "Ana")
    actualizada = gestor.cambiar_estado(tarea.id, "en_progreso")
    assert actualizada.estado == "en_progreso"


# CA1
def test_transicion_pendiente_a_en_progreso_sin_responsable_se_rechaza(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea sin responsable")
    with pytest.raises(ErrorValidacion):
        gestor.cambiar_estado(tarea.id, "en_progreso")
    assert gestor.listar_tareas()[0].estado == "pendiente"


# CA1
def test_transicion_pendiente_a_terminada_lanza_operacion_no_permitida(gestor):
    tarea = gestor.crear_tarea(titulo="Transicion invalida")
    with pytest.raises(OperacionNoPermitida):
        gestor.cambiar_estado(tarea.id, "terminada")
    assert gestor.listar_tareas()[0].estado == "pendiente"


# CA1
def test_transicion_en_progreso_a_terminada_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Completar tarea")
    gestor.asignar_responsable(tarea.id, "Ana")
    gestor.cambiar_estado(tarea.id, "en_progreso")
    actualizada = gestor.cambiar_estado(tarea.id, "terminada")
    assert actualizada.estado == "terminada"


# CA1
def test_transicion_en_progreso_a_pendiente_es_valida(gestor):
    tarea = gestor.crear_tarea(titulo="Devolver tarea")
    gestor.asignar_responsable(tarea.id, "Ana")
    gestor.cambiar_estado(tarea.id, "en_progreso")
    actualizada = gestor.cambiar_estado(tarea.id, "pendiente")
    assert actualizada.estado == "pendiente"


# CA1
def test_cambiar_estado_de_tarea_inexistente_lanza_tarea_no_encontrada(gestor):
    with pytest.raises(TareaNoEncontrada):
        gestor.cambiar_estado("id-inexistente", "en_progreso")
