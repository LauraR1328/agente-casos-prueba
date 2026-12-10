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
def test_rango_incluye_tareas_en_ambos_extremos(gestor):
    t_inicio = gestor.crear_tarea("A", fecha_limite=date(2024, 3, 1))
    t_fin = gestor.crear_tarea("B", fecha_limite=date(2024, 3, 7))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    ids = [t.id for t in resultado]
    assert t_inicio.id in ids
    assert t_fin.id in ids


# CA1
def test_rango_excluye_tarea_justo_antes_del_inicio(gestor):
    t = gestor.crear_tarea("Antes", fecha_limite=date(2024, 2, 29))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    assert t.id not in [x.id for x in resultado]


# CA1
def test_rango_excluye_tarea_justo_despues_del_fin(gestor):
    t = gestor.crear_tarea("Despues", fecha_limite=date(2024, 3, 8))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    assert t.id not in [x.id for x in resultado]


# CA1
def test_rango_de_un_solo_dia_incluye_tarea_de_ese_dia(gestor):
    t = gestor.crear_tarea("Mismo dia", fecha_limite=date(2024, 3, 5))
    resultado = gestor.listar_por_rango(date(2024, 3, 5), date(2024, 3, 5))
    assert t.id in [x.id for x in resultado]


# CA1
def test_rango_incluye_tarea_el_ultimo_dia_a_las_2359(gestor):
    t = gestor.crear_tarea("Noche", fecha_limite=datetime(2024, 3, 7, 23, 59))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    assert t.id in [x.id for x in resultado]


# CA1
def test_rango_con_tareas_desordenadas_devuelve_solo_coincidentes_sin_duplicados(gestor):
    t1 = gestor.crear_tarea("T1", fecha_limite=date(2024, 3, 6))
    t2 = gestor.crear_tarea("T2", fecha_limite=date(2024, 2, 20))
    t3 = gestor.crear_tarea("T3", fecha_limite=date(2024, 3, 2))
    t4 = gestor.crear_tarea("T4", fecha_limite=date(2024, 4, 10))
    t5 = gestor.crear_tarea("T5", fecha_limite=date(2024, 3, 1))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    ids = [t.id for t in resultado]
    assert sorted(ids) == sorted([t1.id, t3.id, t5.id])
    assert len(ids) == len(set(ids))


# CA1
def test_rango_en_anio_bisiesto_2024_incluye_29_de_febrero(gestor):
    t = gestor.crear_tarea("Bisiesto", fecha_limite=date(2024, 2, 29))
    resultado = gestor.listar_por_rango(date(2024, 2, 28), date(2024, 3, 1))
    assert t.id in [x.id for x in resultado]


# CA1
def test_rango_en_anio_bisiesto_2028_incluye_29_de_febrero(gestor):
    t = gestor.crear_tarea("Bisiesto 2028", fecha_limite=date(2028, 2, 29))
    resultado = gestor.listar_por_rango(date(2028, 2, 28), date(2028, 3, 1))
    assert t.id in [x.id for x in resultado]


# CA1
def test_rango_que_cruza_el_anio_incluye_ambas_tareas(gestor):
    t1 = gestor.crear_tarea("Fin de anio", fecha_limite=date(2024, 12, 31))
    t2 = gestor.crear_tarea("Inicio de anio", fecha_limite=date(2025, 1, 1))
    resultado = gestor.listar_por_rango(date(2024, 12, 30), date(2025, 1, 2))
    ids = [x.id for x in resultado]
    assert t1.id in ids
    assert t2.id in ids


# CA2
def test_rango_no_incluye_tareas_sin_fecha_limite(gestor):
    sin_fecha = gestor.crear_tarea("Sin fecha", fecha_limite=None)
    con_fecha = gestor.crear_tarea("Con fecha", fecha_limite=date(2024, 3, 3))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    ids = [x.id for x in resultado]
    assert sin_fecha.id not in ids
    assert con_fecha.id in ids


# CA3
def test_rango_con_inicio_posterior_al_fin_lanza_error_validacion(gestor):
    with pytest.raises(ErrorValidacion):
        gestor.listar_por_rango(date(2024, 3, 7), date(2024, 3, 1))


# CA3
def test_rango_con_inicio_igual_al_fin_no_se_rechaza(gestor):
    gestor.crear_tarea("Un dia", fecha_limite=date(2024, 3, 5))
    resultado = gestor.listar_por_rango(date(2024, 3, 5), date(2024, 3, 5))
    assert isinstance(resultado, list)


# CA4
def test_rango_sin_coincidencias_devuelve_lista_vacia(gestor):
    gestor.crear_tarea("Lejana", fecha_limite=date(2024, 6, 15))
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    assert resultado == []


# CA4
def test_rango_sin_tareas_registradas_devuelve_lista_vacia(gestor):
    resultado = gestor.listar_por_rango(date(2024, 3, 1), date(2024, 3, 7))
    assert resultado == []
