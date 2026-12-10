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
def test_asignar_responsable_quita_espacios_al_inicio_y_final(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "  Ana López  ")
    assert gestor.obtener_tarea(tarea.id).responsable == "Ana López"


# CA1
def test_asignar_responsable_conserva_espacio_interno(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "Juan  Pérez")
    assert gestor.obtener_tarea(tarea.id).responsable == "Juan  Pérez"


# CA1
def test_asignar_responsable_quita_tabulaciones_y_saltos_de_linea(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "\tMaría\n")
    assert gestor.obtener_tarea(tarea.id).responsable == "María"


# CA1
def test_asignar_responsable_de_un_caracter_se_acepta(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "A")
    assert gestor.obtener_tarea(tarea.id).responsable == "A"


# CA1
def test_asignar_responsable_de_255_caracteres_se_guarda_completo(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    nombre = "a" * 255
    gestor.asignar_responsable(tarea.id, nombre)
    assert gestor.obtener_tarea(tarea.id).responsable == nombre


# CA2
def test_asignar_responsable_de_256_caracteres_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    with pytest.raises(ErrorValidacion):
        gestor.asignar_responsable(tarea.id, "a" * 256)


# CA2
def test_asignar_responsable_vacio_se_rechaza_y_conserva_anterior(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "Ana")
    with pytest.raises(ErrorValidacion):
        gestor.asignar_responsable(tarea.id, "")
    assert gestor.obtener_tarea(tarea.id).responsable == "Ana"


# CA2
def test_asignar_responsable_solo_espacios_no_modifica_tarea(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    with pytest.raises(ErrorValidacion):
        gestor.asignar_responsable(tarea.id, "   ")
    assert gestor.obtener_tarea(tarea.id).responsable is None


# CA2
def test_asignar_responsable_solo_blancos_distintos_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    with pytest.raises(ErrorValidacion):
        gestor.asignar_responsable(tarea.id, "\t\n ")


# CA2
def test_asignar_responsable_none_lanza_error_controlado(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    with pytest.raises(ErrorValidacion):
        gestor.asignar_responsable(tarea.id, None)


# CA2
def test_asignar_responsable_ausente_se_rechaza(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    with pytest.raises((ErrorValidacion, TypeError)):
        gestor.asignar_responsable(tarea.id)


# CA3
def test_reasignar_reemplaza_al_responsable_anterior(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "Ana")
    gestor.asignar_responsable(tarea.id, "Luis")
    responsable = gestor.obtener_tarea(tarea.id).responsable
    assert responsable == "Luis"
    assert "Ana" not in str(responsable)


# CA3
def test_reasignar_mismo_nombre_no_duplica_responsable(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "Ana")
    gestor.asignar_responsable(tarea.id, "Ana")
    assert gestor.obtener_tarea(tarea.id).responsable == "Ana"


# CA1
# CA3
def test_reasignar_con_espacios_reemplaza_y_guarda_sin_espacios(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
    gestor.asignar_responsable(tarea.id, "Ana")
    gestor.asignar_responsable(tarea.id, "  Luis  ")
    assert gestor.obtener_tarea(tarea.id).responsable == "Luis"


# CA2
# CA3
def test_reasignacion_con_nombre_vacio_mantiene_ana(gestor):
    tarea = gestor.crear_tarea("Tarea 1", "Descripción")
