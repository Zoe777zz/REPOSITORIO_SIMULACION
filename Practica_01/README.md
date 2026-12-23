# APE 01 — Construcción y simulación computacional de un modelo matemático

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_01.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U1 · Introducción a la simulación |
| Tecnología | Python · NumPy · Matplotlib |

## 1. Objetivo

Modelar un índice de lluvia horario a partir de humedad, nubosidad y temperatura, y comparar dos ponderaciones del modelo.

## 2. Modelo y parámetros

Los registros de nueve horas (06:00–22:00) están en `datos/datos_clima.py`. Se normalizan humedad H y nubosidad N dividiendo entre 100; el factor Tf depende de la temperatura.

| Modelo | Índice I |
|---|---|
| Original | `0.5*H + 0.3*N + 0.2*Tf` |
| Ajustado | `0.4*H + 0.4*N + 0.2*Tf` |

| Intervalo | Clasificación |
|---|---|
| I < 0.40 | Sin lluvia |
| 0.40 ≤ I < 0.60 | Baja posibilidad |
| 0.60 ≤ I < 0.75 | Lluvia probable |
| I ≥ 0.75 | Lluvia |

Para comparar otros escenarios, edita los registros o los pesos en el módulo de datos.

## 3. Organización del código

- `main.py`: coordina datos, lógica y presentación.
- `datos/datos_clima.py`: registros, umbrales y ponderaciones.
- `logica/modelo_lluvia.py`: factor de temperatura, índice y clasificación.
- `vista/tabla.py` y `vista/graficas.py`: tablas y gráfica comparativa.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_01
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_01/`:

```bash
python main.py
```

## 6. Resultados y comprobación

Se imprimen las dos tablas con hora, H, N, Tf e índice. Se abre una gráfica con las dos curvas y los tres umbrales. Cierra la ventana para terminar. También se guarda `resultados/indice_lluvia.png`. Comprueba que el índice de cada fila se calcule según los pesos y que los estados correspondan a los umbrales.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 01
```

El script ejecuta los pasos aplicables y termina con `APE 01: OK` solo si todos finalizan correctamente. La comprobación automática no sustituye la demostración visual cuando se solicite.
