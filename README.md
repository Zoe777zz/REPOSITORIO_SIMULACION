# E-portafolio de Simulación

**Universidad Nacional de Loja** · FEIRNNR · Carrera de Computación

| Información | Detalle |
|---|---|
| Estudiante | María Soledad Buri Camacho |
| Asignatura | Simulación |
| Ciclo | Quinto |
| Docente | José O. Guamán Q. |
| Entorno | Ubuntu (Linux) |
| Repositorio | [GitHub — REPOSITORIO_SIMULACION](https://github.com/Zoe777zz/REPOSITORIO_SIMULACION) |

## Presentación

Este e-portafolio reúne las diez Actividades Práctico-Experimentales (APE) desarrolladas en la asignatura de Simulación y constituye el APE adicional de portafolio. Cada actividad contiene su informe técnico, código fuente y documentación de ejecución. Los proyectos se pueden consultar y ejecutar de forma independiente dentro de este **único repositorio**.

El contenido abarca modelos matemáticos, simulación de eventos discretos, modelos epidemiológicos, generación de números pseudoaleatorios, validación estadística, Monte Carlo y generación de variables aleatorias.

## Índice de actividades

| APE | Tema | Tecnología | Documentación |
|---:|---|---|---|
| 01 | Construcción y simulación computacional de un modelo matemático | Python · NumPy · Matplotlib | [README](Practica_01/README.md) · [PDF](Practica_01/APE_01.pdf) |
| 02 | Comparación de modelos determinísticos, estocásticos, discretos y continuos | Python · NumPy · Matplotlib | [README](Practica_02/README.md) · [PDF](Practica_02/APE_02.pdf) |
| 03 | Simulación de una línea de espera M/M/1 mediante SimPy | Python · Flask · SimPy · NumPy · Matplotlib | [README](Practica_03/README.md) · [PDF](Practica_03/APE_03.pdf) |
| 04 | Análisis comparativo de herramientas: modelo SIR | Java · NetLogo 7 | [README](Practica_04/README.md) · [PDF](Practica_04/APE_04.pdf) |
| 05 | Generador congruencial lineal (LCG) | Python · Java · Matplotlib | [README](Practica_05/README.md) · [PDF](Practica_05/APE_05.pdf) |
| 06 | Validación estadística de números pseudoaleatorios | Python · Java · SciPy · Matplotlib | [README](Practica_06/README.md) · [PDF](Practica_06/APE_06.pdf) |
| 07 | Estimación de π mediante Monte Carlo | Python · Java · Matplotlib | [README](Practica_07/README.md) · [PDF](Practica_07/APE_07.pdf) |
| 08 | Generación de variables aleatorias por transformada inversa | Python · Java · NumPy · Pandas · Matplotlib | [README](Practica_08/README.md) · [PDF](Practica_08/PRACTICA_08.pdf) |
| 09 | Generación de variables aleatorias por aceptación-rechazo de Von Neumann | Python · Java · NumPy · SciPy · Matplotlib | [README](Practica_09/README.md) · [PDF](Practica_09/PRACTICA_09.pdf) |
| 10 | Análisis y generación computacional de distribuciones de probabilidad | Python · NumPy · SciPy · Pandas · Matplotlib · Tkinter | [README](Practica_10/README.md) · [PDF](Practica_10/PRACTICA_10.pdf) |

## Organización

```text
REPOSITORIO_SIMULACION/
├── README.md
├── requirements.txt
├── .gitignore
├── docs/
│   └── COMPROBACION.md
├── scripts/
│   └── comprobar.sh
├── Practica_01/
├── Practica_02/
├── Practica_03/
├── Practica_04/
├── Practica_05/
├── Practica_06/
├── Practica_07/
├── Practica_08/
├── Practica_09/
└── Practica_10/
```

Cada carpeta contiene un README con objetivo, modelo matemático, parámetros, estructura, comandos y resultados esperados. Los PDF se conservan junto al código correspondiente. Los archivos de salida se pueden regenerar con los programas; no es necesario conservar entornos virtuales ni archivos compilados en Git.

## Requisitos en Ubuntu

Se recomienda Ubuntu 24.04 con Python 3.12 y JDK 17 o 21. Instala las herramientas una vez en una terminal:

```bash
sudo apt update
sudo apt install -y git python3 python3-venv python3-pip python3-tk openjdk-17-jdk
```

Comprueba la instalación:

```bash
git --version
python3 --version
java -version
javac -version
```

Para la visualización de la APE 04 se requiere además [NetLogo 7](https://ccl.northwestern.edu/netlogo/). Java no requiere librerías de terceros. Para las interfaces de escritorio se necesita una sesión gráfica; para la APE 03, un navegador web.

## Instalación y ejecución

### 1. Clonar el repositorio una sola vez

```bash
git clone https://github.com/Zoe777zz/REPOSITORIO_SIMULACION.git
cd REPOSITORIO_SIMULACION
```

### 2. Crear un entorno virtual para todas las prácticas de Python

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

El archivo general incluye las dependencias de los APE. No se utiliza `sudo pip` ni se instala el código fuera del entorno virtual. Si solo se quiere preparar una actividad, su README indica el archivo de dependencias particular.

### 3. Seleccionar y ejecutar un APE

Desde la raíz entra en la carpeta correspondiente. Ejemplo con APE 01:

```bash
cd Practica_01
python main.py
```

Para elegir otro APE, cierra el programa, vuelve a la raíz con `cd ..` y consulta su README en el índice. Para la APE 03 ejecuta `python app.py` en su carpeta y abre http://127.0.0.1:5000. Para Java, aplica los comandos de compilación y ejecución del README correspondiente.

### 4. Comprobar la ejecución

Desde la **raíz** del repositorio:

```bash
# Ejecutar únicamente APE 08
bash scripts/comprobar.sh 08

# Ejecutar los diez APE de forma automatizada
bash scripts/comprobar.sh todos
```

La comprobación usa Matplotlib sin ventanas y vuelve a generar los resultados. Para APE 03 prueba el acceso HTTP mediante el cliente de prueba de Flask; para APE 04 verifica el CSV de Java, pero NetLogo debe abrirse aparte; para APE 10 ejecuta el modo de consola. Cada práctica solo imprime OK después de completar sus pasos. Consulta el [registro de comprobación técnica](docs/COMPROBACION.md) para conocer el alcance de las pruebas realizadas.

### 5. Actualizar y volver a ejecutar posteriormente

Desde la raíz, para obtener cambios publicados:

```bash
git pull
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Si hay cambios locales, revísalos con `git status` antes de actualizar. No vuelvas a clonar para cada práctica. Para salir del entorno virtual usa `deactivate`.

## Guía para la comprobación académica

1. Seleccionar cualquier APE en el índice.
2. Leer los parámetros y seguir los comandos de su README.
3. Ejecutar el código y revisar los resultados esperados.
4. Interpretar las tablas y gráficas en relación con el modelo y los parámetros.
5. Consultar el informe PDF como evidencia del trabajo.

Las semillas definidas permiten reproducir experimentos deterministas. En los ensayos con semilla automática y mediciones de tiempo, los valores pueden cambiar entre ejecuciones. Esto es parte de su naturaleza experimental.
