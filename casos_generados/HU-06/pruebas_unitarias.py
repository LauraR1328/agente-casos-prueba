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

# CA1: filtra solo las tareas con el estado seleccionado
def test_filtrar_pendiente_devuelve_solo_pendientes(gestor):
    t_pend = gestor.crear_tarea("pendiente")
    t_curso = gestor.crear_tarea("en curso", responsable="ana")
    gestor.cambiar_estado(t_curso.id, "en_progreso")
    t_term = gestor.crear_tarea("terminada", responsable="luis")
    gestor.cambiar_estado(t_term.id, "en_progreso")
    gestor.cambiar_estado(t_term.id, "terminada")

    resultado = gestor.filtrar_por_estado("pendiente")

    assert [t.id for t in resultado] == [t_pend.id]  # CA1


# CA1: un estado con una sola tarea devuelve exactamente esa tarea
def test_filtrar_estado_con_una_sola_tarea_devuelve_esa_tarea(gestor):
    t_pend = gestor.crear_tarea("unica pendiente")
    t_curso = gestor.crear_tarea("en curso", responsable="ana")
    gestor.cambiar_estado(t_curso.id, "en_progreso")

    resultado = gestor.filtrar_por_estado("pendiente")

    assert len(resultado) == 1  # CA1
    assert resultado[0].id == t_pend.id  # CA1


# CA1: si todas las tareas comparten estado, devuelve la lista completa
def test_filtrar_cuando_todas_comparten_estado_devuelve_lista_completa(gestor):
    creadas = [gestor.crear_tarea(f"t{i}") for i in range(3)]

    resultado = gestor.filtrar_por_estado("pendiente")

    assert sorted(t.id for t in resultado) == sorted(t.id for t in creadas)  # CA1


# CA1: una tarea duplicada con el mismo estado devuelve ambas copias
def test_filtrar_devuelve_ambas_copias_de_tarea_duplicada(gestor):
    a = gestor.crear_tarea("repetida")
    b = gestor.crear_tarea("repetida")

    resultado = gestor.filtrar_por_estado("pendiente")

    ids = [t.id for t in resultado]
    assert a.id in ids and b.id in ids and len(ids) == 2  # CA1


# CA1 (valor límite): primer estado de la enumeración ("pendiente")
def test_filtrar_primer_estado_de_enumeracion_devuelve_solo_sus_tareas(gestor):
    pend = gestor.crear_tarea("p")
    curso = gestor.crear_tarea("c", responsable="ana")
    gestor.cambiar_estado(curso.id, "en_progreso")

    resultado = gestor.filtrar_por_estado("pendiente")

    assert [t.id for t in resultado] == [pend.id]  # CA1


# CA1 (valor límite): último estado de la enumeración ("terminada")
def test_filtrar_ultimo_estado_de_enumeracion_devuelve_solo_sus_tareas(gestor):
    pend = gestor.crear_tarea("p")
    term = gestor.crear_tarea("t", responsable="ana")
    gestor.cambiar_estado(term.id, "en_progreso")
    gestor.cambiar_estado(term.id, "terminada")

    resultado = gestor.filtrar_por_estado("terminada")

    assert [t.id for t in resultado] == [term.id]  # CA1
    assert pend.id not in [t.id for t in resultado]  # CA1


# CA1 (volumen límite): 10000 tareas, 1 coincide
def test_filtrar_10000_tareas_con_una_coincidencia_devuelve_solo_esa(gestor):
    for i in range(9999):
        t = gestor.crear_tarea(f"t{i}", responsable="ana")
        gestor.cambiar_estado(t.id, "en_progreso")
    objetivo = gestor.crear_tarea("objetivo")

    resultado = gestor.filtrar_por_estado("pendiente")

    assert len(resultado) == 1  # CA1
    assert resultado[0].id == objetivo.id  # CA1


# CA1: tras pasar una tarea de pendiente a en_progreso, el filtro "pendiente" ya no la incluye
def test_filtrar_pendiente_tras_cambio_de_estado_no_incluye_la_tarea(gestor):
    t = gestor.crear_tarea("cambiante", responsable="ana")
    assert t.id in [x.id for x in gestor.filtrar_por_estado("pendiente")]

    gestor.cambiar_estado(t.id, "en_progreso")

    assert t.id not in [x.id for x in gestor.filtrar_por_estado("pendiente")]  # CA1


# CA2 (lista vacía): lista de tareas vacía con estado válido devuelve lista vacía
def test_filtrar_lista_vacia_con_estado_valido_devuelve_lista_vacia(gestor):
    assert gestor.filtrar_por_estado("pendiente") == []  # CA2


# CA2: estado válido sin coincidencias devuelve lista vacía, no None ni error
def test_filtrar_estado_valido_sin_coincidencias_devuelve_lista_vacia(gestor):
    gestor.crear_tarea("pendiente")

    resultado = gestor.filtrar_por_estado("terminada")

    assert resultado is not None  # CA2
    assert resultado == []  # CA2


# CA2: sin coincidencias no lanza excepción ni devuelve código de error
def test_filtrar_sin_coincidencias_no_lanza_excepcion(gestor):
    gestor.crear_tarea("pendiente")

    try:
        resultado = gestor.filtrar_por_estado("en_progreso")
    except Exception as e:  # CA2
        pytest.fail(f"No debería lanzar excepción: {e}")

    assert isinstance(resultado, list)  # CA2
    assert len(resultado) == 0  # CA2


# CA2: filtrar "pendiente" cuando solo hay tareas terminadas devuelve lista vacía
def test_filtrar_pendiente_con_solo_terminadas_devuelve_lista_vacia(gestor):
    t = gestor.crear_tarea("t", responsable="ana")
    gestor.cambiar_estado(t.id, "en_progreso")
    gestor.cambiar_estado(t.id, "terminada")

    assert gestor.filtrar_por_estado("pendiente") == []  # CA2


# CA3: estado desconocido "cancelado_x" se rechaza
def test_filtrar_estado_desconocido_se_rechaza(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.filtrar_por_estado("cancelado_x")  # CA3


# CA3: cadena vacía se rechaza
