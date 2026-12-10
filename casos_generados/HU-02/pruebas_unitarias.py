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
def test_editar_titulo_de_un_caracter_se_refleja(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    gestor.editar_tarea(tarea.id, titulo="X")
    assert gestor.obtener_tarea(tarea.id).titulo == "X"


# CA2
def test_editar_titulo_en_maximo_permitido_se_guarda(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    titulo_max = "a" * 100
    gestor.editar_tarea(tarea.id, titulo=titulo_max)
    assert gestor.obtener_tarea(tarea.id).titulo == titulo_max


# CA2
def test_editar_titulo_superior_al_maximo_se_rechaza(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    with pytest.raises(ErrorValidacion):
        gestor.editar_tarea(tarea.id, titulo="a" * 101)


# CA2
def test_editar_titulo_cadena_vacia_se_rechaza_con_mensaje(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    with pytest.raises(ErrorValidacion, match=r"."):
        gestor.editar_tarea(tarea.id, titulo="")


# CA2
def test_editar_titulo_solo_espacios_se_rechaza(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    with pytest.raises(ErrorValidacion):
        gestor.editar_tarea(tarea.id, titulo="     ")


# CA2
def test_editar_titulo_con_espacios_laterales_aplica_recorte(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    gestor.editar_tarea(tarea.id, titulo="   Hola mundo   ")
    assert gestor.obtener_tarea(tarea.id).titulo == "Hola mundo"


# CA2
def test_editar_titulo_nulo_se_rechaza(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    with pytest.raises(ErrorValidacion):
        gestor.editar_tarea(tarea.id, titulo=None)


# CA1
def test_editar_titulo_con_emojis_y_unicode_se_guarda(gestor):
    tarea = gestor.crear_tarea(titulo="Titulo original")
    titulo = "Revisión ñandú 🚀 #1 (über) 日本語"
    gestor.editar_tarea(tarea.id, titulo=titulo)
    assert gestor.obtener_tarea(tarea.id).titulo == titulo


# CA1
def test_editar_descripcion_valida_se_refleja(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea", descripcion="Antigua")
    gestor.editar_tarea(tarea.id, descripcion="Nueva descripción")
    assert gestor.obtener_tarea(tarea.id).descripcion == "Nueva descripción"


# CA1, CA2
def test_editar_descripcion_cadena_vacia_segun_regla_de_creacion(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea", descripcion="Algo")
    gestor.editar_tarea(tarea.id, descripcion="")
    # Según la regla de creación: la descripción vacía se almacena como vacía o nula
    assert not gestor.obtener_tarea(tarea.id).descripcion


# CA1
def test_editar_descripcion_nula_se_comporta_como_en_creacion(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea", descripcion="Algo")
    gestor.editar_tarea(tarea.id, descripcion=None)
    assert not gestor.obtener_tarea(tarea.id).descripcion


# CA1
def test_editar_descripcion_en_longitud_maxima_se_guarda(gestor):
    tarea = gestor.crear_tarea(titulo="Tarea")
    desc_max = "d" * 500
    gestor.editar_tarea(tarea.id, descripcion=desc_max)
    assert gestor.obtener_tarea(tarea.id).descripcion == desc_max


# CA1, CA2
def test_editar_descripcion_un_caracter_mas_que_limite_se_rechaza(gestor):
    tarea = gestor.crear_tarea
