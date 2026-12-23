# APE 07 — Estimación de π mediante Monte Carlo

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_07.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · Java · Matplotlib |

## 1. Objetivo

Estimar π por simulación de puntos aleatorios y contrastar precisión, resultados y tiempos de ambos lenguajes.

## 2. Modelo y parámetros

Se generan pares (x,y) en el cuadrado unitario con el mismo LCG y se cuenta cuántos cumplen `x²+y²≤1`. Estimación: `π≈4*puntos_dentro/N`; error absoluto: diferencia respecto de π. N=1000, 10000, 100000 y 1000000; semilla 2026 y mediana de tres tiempos por N.

El error no tiene que disminuir de forma monótona; la aproximación estadística tiende a mejorar al aumentar N.

## 3. Organización del código

- `python/monte_carlo.py`, `java/MonteCarlo.java`: modelo LCG y Monte Carlo.
- `python/controlador.py`, `java/Controlador.java`: experimentos, comparación y tiempos.
- `python/vista.py`, `java/Vista.java`: presentación.
- `python/main.py`, `java/Main.java`: puntos de entrada.
- `resultados/`: CSV y gráficas.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_07
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_07/`:

```bash
python python/main.py
mkdir -p build
javac -encoding UTF-8 -d build java/*.java
java -cp build Main
python python/main.py comparar
python python/main.py graficar
```

## 6. Resultados y comprobación

Se generan los CSV `resultados_python.csv`, `resultados_java.csv`, las dos secuencias y `comparacion.csv` dentro de resultados. Los conteos, estimaciones y secuencias iniciales coinciden; la duración puede variar. Las gráficas son `convergencia_pi.png`, `error_absoluto.png` y `comparacion_tiempos.png`.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 07
```

El script ejecuta los pasos aplicables y termina con `APE 07: OK` solo si todos finalizan correctamente. Las salidas se regeneran y pueden reemplazar los archivos de ejemplo.
