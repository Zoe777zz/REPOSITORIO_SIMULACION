# APE 06 — Validación estadística de números pseudoaleatorios

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_06.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · Java · SciPy · Matplotlib |

## 1. Objetivo

Aplicar Chi-cuadrado y Kolmogorov–Smirnov para contrastar la uniformidad de dos configuraciones LCG y comparar los lenguajes.

## 2. Modelo y parámetros

| Configuración | a | c | m |
|---|---:|---:|---:|
| Buena | 1664525 | 1013904223 | 2³² |
| Mala | 5 | 1 | 16 |

Se generan 10000 valores por configuración con semilla 2026, diez intervalos y α=0.05. Chi-cuadrado usa nueve grados de libertad. KS compara la distribución acumulada empírica con U(0,1). Si p < 0.05 se rechaza H0 (uniformidad); si p ≥ 0.05, no se rechaza. No rechazar H0 no demuestra independencia ni aleatoriedad perfecta.

La comparación adicional estima π para N=1000, 10000, 100000 y 1000000, con mediana de tres tiempos. Java aproxima el valor p de KS asintóticamente, por lo que puede diferir de SciPy.

## 3. Organización del código

- `python/generador.py` y `python/practica06.py`: LCG y contrastes estadísticos.
- `java/Generador.java` y `java/Practica06.java`: implementación Java.
- `comparar.py`: compila Java, compara checksums y estimación π, registra tiempos.
- `resultados/`: CSV, tablas de pruebas y gráficas.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_06
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_06/`:

```bash
python python/practica06.py
mkdir -p build
javac -encoding UTF-8 -d build java/*.java
java -cp build Practica06 analizar buena 10000 2026 resultados/java_buena
java -cp build Practica06 analizar mala 10000 2026 resultados/java_mala
python comparar.py
```

## 6. Resultados y comprobación

Revisa los estadísticos y valores p para ambas configuraciones. Las carpetas `resultados/python_buena`, `python_mala`, `java_buena` y `java_mala` (bajo resultados) incluyen secuencia, frecuencias y pruebas; Python genera gráficas. La comparación guarda `resultados/comparacion_python_java.csv` y muestra OK para las ocho combinaciones. Los tiempos varían; un checksum no prueba igualdad elemento a elemento por sí solo.

Para variar parámetros: `python python/practica06.py --n 10000 --semilla 2026 --config buena`. Usa al menos 50 valores para obtener frecuencias esperadas de 5 o más.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 06
```

El script ejecuta los pasos aplicables y termina con `APE 06: OK` solo si todos finalizan correctamente. Las salidas se regeneran y pueden reemplazar los archivos de ejemplo.
