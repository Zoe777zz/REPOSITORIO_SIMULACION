#!/usr/bin/env bash
# Ejecutar desde cualquier directorio. Requiere el entorno virtual general y JDK.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export MPLBACKEND=Agg
PYTHON="${PYTHON:-$ROOT/.venv/bin/python}"
if [[ "$PYTHON" != /* ]]; then PYTHON="$(command -v "$PYTHON")"; fi
seleccion="${1:-todos}"
if [[ "$seleccion" != todos && ! "$seleccion" =~ ^(0[1-9]|10)$ ]]; then
  echo "Uso: bash scripts/comprobar.sh {01|02|...|10|todos}" >&2
  exit 2
fi
if [[ ! -x "$PYTHON" ]]; then echo "Crea .venv e instala requirements.txt desde la raíz." >&2; exit 1; fi
compilar() {
  mkdir -p build
  javac -encoding UTF-8 -d build "$@"
}
verificar() (
  n="$1"
  cd "$ROOT/Practica_$n"
  echo "=== APE $n ==="
  case "$n" in
    01) "$PYTHON" main.py; test -s resultados/indice_lluvia.png ;;
    02) "$PYTHON" main.py; test -s resultados/comparacion_modelos.png ;;
    03) "$PYTHON" - <<'PY'
from app import app
with app.test_client() as cliente:
    assert cliente.get('/').status_code == 200
    respuesta = cliente.post('/api/simulate', json={'repetitions': 1})
    assert respuesta.status_code == 200, respuesta.get_json()
    datos = respuesta.get_json()['data']
    assert len(datos['summaries']) == len(datos['details']) == 3
    for fila in datos['summaries']:
        assert 0 < fila['rho'] < 1 and fila['average_wait_sim'] >= 0
    assert all(d['chart_image'] for d in datos['details'].values())
    assert cliente.post('/api/simulate', json={'repetitions': 0}).status_code == 400
    print('Página, simulación de tres escenarios, gráficas y validación de N: OK')
PY
      ;;
    04) compilar src/Main.java src/modelo/*.java src/controlador/*.java src/vista/*.java
      java -cp build Main
      "$PYTHON" - <<'PY'
import csv
with open('resultados_java.csv') as f:
    filas = list(csv.DictReader(f))
assert len(filas) == 101
assert [int(f['tiempo']) for f in filas] == list(range(101))
assert all(sum(int(f[c]) for c in ['susceptibles','infectados','recuperados']) == 100 for f in filas)
print('101 registros y conservación de población: OK')
PY
      ;;
    05) "$PYTHON" generador_python.py; compilar GeneradorJava.java; java -cp build GeneradorJava; "$PYTHON" comparar.py ;;
    06) "$PYTHON" python/practica06.py
      compilar java/*.java
      java -cp build Practica06 analizar buena 10000 2026 resultados/java_buena
      java -cp build Practica06 analizar mala 10000 2026 resultados/java_mala
      "$PYTHON" comparar.py ;;
    07) "$PYTHON" python/main.py; compilar java/*.java; java -cp build Main
      "$PYTHON" python/main.py comparar; "$PYTHON" python/main.py graficar ;;
    08) "$PYTHON" python/main.py --n 10000 --semilla 2026 --salida resultados/python
      compilar java/Main.java java/modelo/*.java java/controlador/*.java java/vista/*.java
      java -cp build Main 10000 2026 resultados/java
      "$PYTHON" python/vista/graficas.py; "$PYTHON" python/controlador/comparar.py ;;
    09) "$PYTHON" python/main.py
      compilar java/Main.java java/modelo/*.java java/controlador/*.java java/vista/*.java
      java -cp build Main
      "$PYTHON" python/controlador/comparar.py ;;
    10) "$PYTHON" main.py --sin-gui
      "$PYTHON" - <<'PY'
import csv
from pathlib import Path
with open('resultados/comparacion.csv') as f:
    assert len(list(csv.DictReader(f))) == 9
assert len(list(Path('resultados/graficas').glob('*.png'))) == 9
print('Nueve distribuciones y nueve gráficas: OK')
PY
      ;;
  esac
  echo "APE $n: OK (ejecución automatizada)"
)
if [[ "$seleccion" == todos ]]; then
  for n in 01 02 03 04 05 06 07 08 09 10; do verificar "$n"; done
else
  verificar "$seleccion"
fi
echo "Comprobación terminada correctamente."
