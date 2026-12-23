# APE 05 — Generador congruencial lineal (LCG)

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_05.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · Java · Matplotlib |

## 1. Objetivo

Generar secuencias pseudoaleatorias en Python y Java y comprobar la reproducibilidad con dos semillas.

## 2. Modelo y parámetros

| Parámetro | Valor |
|---|---:|
| Multiplicador a | 1664525 |
| Incremento c | 1013904223 |
| Módulo m | 2³² |
| Semillas | 12345 y 54321 |
| Valores por semilla | 10000 |

`X(n+1) = (a*X(n)+c) mod m`; `U(n)=X(n)/m`. El primer estado exportado es X1 (no la semilla X0). El período teórico máximo es 2³² por Hull-Dobell: c y m son coprimos y a-1 es múltiplo de 4. La muestra no comprueba el ciclo completo.

## 3. Organización del código

- `generador_python.py`: genera secuencias y gráficas.
- `GeneradorJava.java`: genera secuencias equivalentes.
- `comparar.py`: comprueba ambas semillas y exporta 20 filas de ejemplo.
- `salidas/`: CSV y PNG.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_05
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_05/`:

```bash
python generador_python.py
mkdir -p build
javac -encoding UTF-8 -d build GeneradorJava.java
java -cp build GeneradorJava
python comparar.py
```

## 6. Resultados y comprobación

La consola indica que coinciden los 10000 valores en los dos lenguajes, y que la otra semilla también coincide entre lenguajes pero cambia la secuencia. Consulta `salidas/comparacion_20.csv`, los cuatro archivos de secuencias, `grafica_secuencias.png` e `histograma.png`. La comparación comprueba toda la muestra, no solo las primeras 20 filas.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 05
```

El script ejecuta los pasos aplicables y termina con `APE 05: OK` solo si todos finalizan correctamente. Las salidas se regeneran y pueden reemplazar los archivos de ejemplo.
