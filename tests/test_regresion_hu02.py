"""Pruebas de regresión para HU-02 CA3: si una validación falla, la tarea no cambia."""
from datetime import date

import pytest

from gestor_tareas import GestorTareas, ErrorValidacion

HOY = date(2026, 10, 20)


@pytest.fixture
def gestor():
    return GestorTareas(hoy=lambda: HOY)


def test_fecha_invalida_no_cambia_el_titulo(gestor):
    tarea = gestor.crear_tarea("Original")
    with pytest.raises(ErrorValidacion):
        gestor.editar_tarea(tarea.id, titulo="Nuevo", fecha_limite=date(2026, 10, 1))
    assert gestor.obtener_tarea(tarea.id).titulo == "Original"


def test_titulo_invalido_no_cambia_la_fecha(gestor):
    tarea = gestor.crear_tarea("Original", fecha_limite=date(2026, 11, 1))
    with pytest.raises(ErrorValidacion):
        gestor.editar_tarea(tarea.id, titulo="   ", fecha_limite=date(2026, 12, 1))
    assert gestor.obtener_tarea(tarea.id).fecha_limite == date(2026, 11, 1)
