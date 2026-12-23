# APE 02 — Comparación de modelos determinísticos, estocásticos, discretos y continuos

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_02.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U1 · Introducción a la simulación |
| Tecnología | Python · NumPy · Matplotlib |

## 1. Objetivo

Comparar cuatro formas de representar el crecimiento de una población y observar la influencia del ruido aleatorio y del paso de integración.

## 2. Modelo y parámetros

Los datos iniciales son `[1000, 1100, 1250, 1400, 1600, 1850, 2100]`. El programa obtiene P0=1000, seis períodos y la tasa media de crecimiento relativo de los datos (aprox. 0.1318).

| Modelo | Ecuación |
|---|---|
| Determinístico | `P(t) = P0*exp(r*t)` |
| Discreto | `P(t+1) = P(t) + r*P(t)` |
| Estocástico | `P(t+1) = max(0, P(t) + r*P(t) + ε)` |
| Continuo (Euler) | `P(t+dt) = P(t) + dt*r*P(t)` |

El ruido ε es normal con media cero y desviación 50; el paso Euler es 0.1; semilla 42. Para experimentar modifica `datos/datos_poblacion.py`.

## 3. Organización del código

- `main.py`: obtiene parámetros, ejecuta los modelos y muestra resultados.
- `datos/datos_poblacion.py`: datos y configuración.
- `logica/parametros.py` y `logica/modelo_*.py`: estimación de parámetros y cuatro modelos independientes.
- `vista/consola.py` y `vista/graficas.py`: presentación de parámetros y curvas.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_02
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_02/`:

```bash
python main.py
```

## 6. Resultados y comprobación

La consola muestra P0, r, sigma, dt y tiempo. Se abre una gráfica de población frente al tiempo con cuatro curvas y se guarda `resultados/comparacion_modelos.png`. Las trayectorias parten de P0=1000 y divergen según las ecuaciones. Cierra la ventana para terminar.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 02
```

El script ejecuta los pasos aplicables y termina con `APE 02: OK` solo si todos finalizan correctamente. La comprobación automática no sustituye la demostración visual cuando se solicite.
