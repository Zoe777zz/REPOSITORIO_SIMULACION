# APE 03 — Simulación de una línea de espera M/M/1 mediante SimPy

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_03.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U1 · Introducción a la simulación |
| Tecnología | Python · Flask · SimPy · NumPy · Matplotlib |

## 1. Objetivo

Simular una cola FIFO con un servidor y comparar sus medidas de espera con las métricas teóricas de M/M/1 mediante una interfaz web local.

## 2. Modelo y parámetros

| Escenario | Llegadas λ | Servicio μ | Utilización ρ=λ/μ |
|---|---:|---:|---:|
| 1 | 2.0 | 3.0 | 0.6667 |
| 2 | 2.5 | 3.0 | 0.8333 |
| 3 | 2.9 | 3.0 | 0.9667 |

Cada escenario se ejecuta durante 1000 unidades de tiempo; se descarta el 10 % inicial como calentamiento. Llegadas y servicios tienen tiempos exponenciales. N (1 a 50) es el número de repeticiones; se crea una semilla por repetición compartida entre escenarios. Para un sistema estable se cumple λ < μ.

Métricas: `L=λ/(μ-λ)`, `Lq=λ²/[μ(μ-λ)]`, `W=1/(μ-λ)`, `Wq=λ/[μ(μ-λ)]`.

## 3. Organización del código

- `app.py`: servidor Flask y rutas web.
- `src/models/mm1_model.py`: simulación de eventos discretos con SimPy.
- `src/controllers/simulation_controller.py`: repeticiones y coordinación.
- `src/patterns/`: Factory de escenarios y Strategy de métricas.
- `src/analyzers/result_analyzer.py`: promedios simulados.
- `src/views/chart_view.py`, `templates/` y `static/`: gráficas, HTML, CSS y JavaScript.

## 4. Preparación del entorno

Completa una sola vez la [instalación general](../README.md#instalación-y-ejecución). Desde la raíz del repositorio clonado:

```bash
cd Practica_03
source ../.venv/bin/activate
```

Las dependencias de esta práctica están en [requirements.txt](requirements.txt). Si solo quieres preparar este APE, puedes instalarlas con `python -m pip install -r requirements.txt` dentro del entorno activo.

## 5. Ejecución

Desde `Practica_03/`:

```bash
python app.py
```

## 6. Resultados y comprobación

Abre [http://127.0.0.1:5000](http://127.0.0.1:5000), introduce N (por ejemplo 1) y ejecuta. La tabla incluye ρ, L, Lq, W, Wq y promedios simulados; hay gráficas de cola, espera y utilización y una animación conceptual FIFO. Los datos se mantienen en memoria. Al aumentar λ hacia μ, crece la espera teórica; las mediciones simuladas varían por semilla. Detén Flask con Ctrl+C. Si el puerto 5000 está ocupado, ciérralo antes.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 03
```

El script ejecuta los pasos aplicables y termina con `APE 03: OK` solo si todos finalizan correctamente. La comprobación automática no sustituye la demostración visual cuando se solicite.
