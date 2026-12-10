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
def test_eliminar_existente_hace_que_consulta_por_id_no_encuentre(gestor):
    t = gestor.crear_tarea("Comprar pan", fecha=HOY)
    gestor.eliminar_tarea(t.id)
    with pytest.raises(TareaNoEncontrada):
        gestor.obtener_tarea(t.id)


# CA1
def test_tarea_eliminada_no_aparece_en_listado_completo(gestor):
    t = gestor.crear_tarea("Comprar pan", fecha=HOY)
    otra = gestor.crear_tarea("Barrer", fecha=HOY)
    gestor.eliminar_tarea(t.id)
    ids = [x.id for x in gestor.listar_tareas()]
    assert t.id not in ids
    assert otra.id in ids


# CA1
def test_tarea_eliminada_no_aparece_en_busqueda_por_texto(gestor):
    t = gestor.crear_tarea("Comprar pan integral", fecha=HOY)
    assert any(x.id == t.id for x in gestor.buscar_tareas("pan"))
    gestor.eliminar_tarea(t.id)
    assert all(x.id != t.id for x in gestor.buscar_tareas("pan"))


# CA1
def test_tarea_eliminada_no_aparece_al_filtrar_por_estado(gestor):
    pendiente = gestor.crear_tarea("Pendiente", fecha=HOY)
    terminada = gestor.crear_tarea("Terminada", fecha=HOY)
    gestor.asignar_responsable(terminada.id, "Ana")
    gestor.cambiar_estado(terminada.id, "en_progreso")
    gestor.cambiar_estado(terminada.id, "terminada")

    gestor.eliminar_tarea(pendiente.id)
    gestor.eliminar_tarea(terminada.id)

    assert all(x.id != pendiente.id for x in gestor.filtrar_por_estado("pendiente"))
    assert all(x.id != terminada.id for x in gestor.filtrar_por_estado("terminada"))


# CA1
def test_contador_total_disminuye_exactamente_en_uno(gestor):
    t = gestor.crear_tarea("A", fecha=HOY)
    gestor.crear_tarea("B", fecha=HOY)
    gestor.crear_tarea("C", fecha=HOY)
    antes = len(gestor.listar_tareas())
    gestor.eliminar_tarea(t.id)
    assert len(gestor.listar_tareas()) == antes - 1


# CA1, CA3
