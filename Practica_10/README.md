# APE 10 — Análisis y generación computacional de distribuciones de probabilidad

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](PRACTICA_10.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U2 · Números pseudoaleatorios y variables aleatorias |
| Tecnología | Python · NumPy · SciPy · Pandas · Matplotlib · Tkinter |

## 1. Objetivo

Generar y estudiar nueve distribuciones mediante aceptación-rechazo, comparando estadísticos experimentales con los teóricos.

## 2. Modelo y parámetros

| Distribución | Parámetros |
|---|---|
| Uniforme | a=2, b=8 |
| Beta | α=2, β=3 |
| Erlang | k=3, θ=2 |
| Triangular | a=2, moda=5, b=10 |
| Exponencial | θ=3 |
| Gamma | k=2.5, θ=1.4 |
| Poisson | λ=4 |
| Johnson SU | a=-0.5, b=1.6, localización=0, escala=2 |
| Normal | μ=10, σ=2 |

Se solicitan por defecto 10000 valores **aceptados** por distribución (90000 en total), semilla 2026. Se acepta un candidato cuando `U<f(X)/(M*g(X))` y se repite hasta completar la muestra. Para Johnson SU se aplica sobre una variable normal latente; para Poisson se emplea masa, no densidad. Eficiencia teórica: 50 % en ocho distribuciones y 56.25 % en Beta(2,3).

La interfaz permite N entre 1 y 1000000 y semilla entre 0 y 4294967295. θ representa escala.

## 3. Organización del código

- `main.py`: entrada gráfica o por consola.
- `Model/modelo.py`: distribuciones, propuestas y aceptación-rechazo.
- `Controller/controlador.py`: valida parámetros y ejecuta cada experimento.
- `View/vista.py`: interfaz Tkinter, gráficas y CSV.
- `resultados/`: tabla comparativa y figuras.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_10
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_10/`:

```bash
python main.py
```

## 6. Resultados y comprobación

En la ventana, ingresa N y semilla, pulsa Generar y selecciona una distribución en la tabla para visualizarla. Se guarda `resultados/comparacion.csv` con medias, varianzas, desviaciones e índices de aceptación, y nueve PNG en `resultados/graficas/`. También puedes ejecutar sin abrir una ventana con `python main.py --sin-gui`, que usa los parámetros predeterminados. La media y varianza muestrales deben aproximarse a las teóricas, sin necesidad de coincidir exactamente.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 10
```

El script ejecuta los pasos aplicables y termina con `APE 10: OK` solo si todos finalizan correctamente. La comprobación automática no sustituye la demostración visual cuando se solicite.
