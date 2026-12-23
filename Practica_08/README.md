# APE 08 — Generación de variables aleatorias por transformada inversa

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](PRACTICA_08.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · Java · NumPy · Pandas · Matplotlib |

## 1. Objetivo

Generar muestras exponenciales a partir de uniformes pseudoaleatorios y comparar las medidas teóricas y experimentales.

## 2. Modelo y parámetros

Se generan 10000 uniformes en (0,1) mediante un LCG de 32 bits, semilla 2026. La transformada es `X=-ln(1-U)/λ`.

| λ | Media teórica 1/λ | Varianza teórica 1/λ² |
|---|---:|---:|
| 0.5 | 2 | 4 |
| 1.0 | 1 | 1 |
| 2.0 | 0.5 | 0.25 |

La uniforme tiene media 0.5 y varianza 1/12. Se usa varianza poblacional (divisor N). En ambos lenguajes se comparten los parámetros y se comparan las salidas numéricas.

## 3. Organización del código

- `python/modelo/distribuciones.py`: LCG, transformada y estadística.
- `python/controlador/simulacion.py` y `python/main.py`: escenarios y ejecución.
- `python/controlador/comparar.py`: comparación de CSV.
- `python/vista/`: tablas y gráficas.
- `java/`: modelo, controlador, vista y punto de entrada propios.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_08
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_08/`:

```bash
python python/main.py --n 10000 --semilla 2026 --salida resultados/python
mkdir -p build
javac -encoding UTF-8 -d build java/Main.java java/modelo/*.java java/controlador/*.java java/vista/*.java
java -cp build Main 10000 2026 resultados/java
python python/vista/graficas.py
python python/controlador/comparar.py
```

## 6. Resultados y comprobación

Se crean `muestras.csv` y `estadisticas.csv` por lenguaje, cuatro PNG en `resultados/graficas/` y `resultados/comparacion.txt`. Debe aparecer “Comparacion Python/Java: CORRECTA” (tolerancia 1e-9). Una λ mayor concentra los valores cerca de cero y reduce la media y la varianza.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 08
```

El script ejecuta los pasos aplicables y termina con `APE 08: OK` solo si todos finalizan correctamente. Las salidas se regeneran y pueden reemplazar los archivos de ejemplo.
