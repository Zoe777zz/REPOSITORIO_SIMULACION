# APE 04 — Análisis comparativo de herramientas: modelo SIR

[Volver al e-portafolio](../README.md) · [Informe técnico PDF](APE_04.pdf)

| Información | Detalle |
|---|---|
| Asignatura | Simulación · Quinto ciclo |
| Estudiante | María Soledad Buri Camacho |
| Docente | José O. Guamán Q. |
| Unidad | U1 · Introducción a la simulación |
| Tecnología | Java · NetLogo 7 |

## 1. Objetivo

Simular la evolución epidemiológica de una población cerrada con Java y visualizar los registros con NetLogo.

## 2. Modelo y parámetros

| Parámetro | Valor |
|---|---:|
| Población | 100 |
| S, I, R iniciales | 95, 5, 0 |
| Probabilidad de contagio β | 0.30 |
| Probabilidad de recuperación γ | 0.10 |
| Pasos | 100 |
| Semilla | 2026 |

Cada infectado elige un contacto aleatorio distinto; el contagio y la recuperación se aplican de forma simultánea por paso. Los 101 registros (tiempos 0–100) deben conservar S+I+R=100. Es un modelo estocástico por individuos, no una solución directa de ecuaciones diferenciales SIR. Parámetros en `src/Main.java`.

## 3. Organización del código

- `src/Main.java`: parámetros y entrada.
- `src/modelo/`: estados, individuos, dinámica SIR, registros y exportador CSV.
- `src/controlador/ControladorSir.java`: coordina simulación y vista.
- `src/vista/VistaConsola.java`: salida de consola.
- `modelo_sir_netlogo.nlogox`: visualización NetLogo 7.

## 4. Preparación del entorno

Instala el JDK de Java y NetLogo 7 según los [requisitos del portafolio](../README.md#requisitos-en-ubuntu). Trabaja desde la raíz del repositorio clonado.

```bash
cd Practica_04
```

Para ejecutar Java no se requieren dependencias de Python. La revisión automatizada común sí utiliza el entorno virtual general.

## 5. Ejecución

Desde `Practica_04/`:

```bash
mkdir -p build
javac -encoding UTF-8 -d build src/Main.java src/modelo/*.java src/controlador/*.java src/vista/*.java
java -cp build Main
```

## 6. Resultados y comprobación

Java guarda `resultados_java.csv` con encabezado y 101 filas. La primera es `0,95,5,0`. Confirma S+I+R=100 en cada registro.

**Visualización:** abre `modelo_sir_netlogo.nlogox` con NetLogo 7. Presiona CARGAR JAVA y selecciona el CSV generado; pulsa SIMULAR (Forever) para reproducir los datos y LIMPIAR para reiniciar. Las cuatro gráficas representan S, I, R y su evolución conjunta. NetLogo reproduce los resultados, no vuelve a calcular los contagios.

## 7. Verificación automatizada

Para comprobar esta práctica sin abrir ventanas, vuelve a la raíz del repositorio (desde esta carpeta, `cd ..`) y ejecuta:

```bash
bash scripts/comprobar.sh 04
```

El script ejecuta los pasos aplicables y termina con `APE 04: OK` solo si todos finalizan correctamente. La visualización de NetLogo se verifica aparte en su aplicación de escritorio.
