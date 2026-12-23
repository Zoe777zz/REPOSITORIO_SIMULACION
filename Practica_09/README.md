# APE 09 — Generación de variables aleatorias por aceptación-rechazo de Von Neumann

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](PRACTICA_09.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · Java · NumPy · SciPy · Matplotlib |

## 1. Objetivo

Analizar el método de aceptación-rechazo y el efecto de elegir una propuesta que se aproxime mejor a la densidad objetivo.

## 2. Modelo y parámetros

Las densidades tienen soporte [0,1]. Se acepta el candidato X cuando `U≤f(X)/(M*g(X))`.

| Objetivo f | Propuesta g | M | Aceptación teórica |
|---|---|---:|---:|
| 2x | 1 | 2 | 50 % |
| 3x² | 1 | 3 | 33.33 % |
| 2x | 2x | 1 | 100 % |
| 3x² | 2x | 1.5 | 66.67 % |

Para f=2x y g uniforme se usan N=1000, 5000 y 10000; las otras combinaciones usan N=10000. N cuenta candidatos, no aceptados. Semilla 2026, reiniciada por escenario para comparar con números comunes. Las corridas con distintos N son prefijos, no réplicas independientes.

## 3. Organización del código

- `python/modelo/aceptacion.py` y `java/modelo/`: LCG, candidatos y aceptación.
- `python/controlador/` y `java/controlador/`: escenarios y comparación.
- `python/vista/` y `java/vista/`: exportación de tablas y gráficas.
- `python/main.py` y `java/Main.java`: entrada.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_09
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_09/`:

```bash
python python/main.py
mkdir -p build
javac -encoding UTF-8 -d build java/Main.java java/modelo/*.java java/controlador/*.java java/vista/*.java
java -cp build Main
python python/controlador/comparar.py
```

## 6. Resultados y comprobación

Se crean `muestras.csv` y `resumen.csv` para Python y Java, cuatro gráficas y `resultados/comparacion.txt`. Revisa las eficiencias experimentales y sus valores teóricos. El comparador verifica todas las filas con tolerancia numérica 1e-10. La propuesta triangular mejora la eficiencia respecto de la uniforme.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 09
```

El script ejecuta los pasos aplicables y termina con `APE 09: OK` solo si todos finalizan correctamente. Las salidas se regeneran y pueden reemplazar los archivos de ejemplo.
