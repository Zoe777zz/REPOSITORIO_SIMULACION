# Registro de comprobación técnica

**Fecha:** 23 de diciembre de 2026  
**Entorno:** Linux, Python 3.12, compilador Java 21, NumPy 2.1.3, Matplotlib 3.9.2, Pandas 2.3.3, SciPy 1.18.1, Flask 3.1.2 y SimPy 4.1.1.

Se instaló el archivo general de dependencias en un entorno virtual nuevo y se ejecutaron los diez APE en una copia de trabajo sin archivos previos de resultados ni clases compiladas. El comando de comprobación fue equivalente a `bash scripts/comprobar.sh todos`.

| APE | Comprobación realizada | Resultado |
|---:|---|---|
| 01 | Ejecutó los dos modelos, imprimió tablas y generó la gráfica PNG. | OK |
| 02 | Ejecutó cuatro modelos y guardó la comparación gráfica. | OK |
| 03 | Cliente de pruebas Flask: página, simulación de tres escenarios, gráficas y validación de N=0. | OK |
| 04 | Compiló Java; 101 filas y S+I+R=100 en todas ellas. | OK (Java) |
| 05 | Coincidencia de 10 000 valores por semilla entre Python y Java; cambio de secuencia con segunda semilla. | OK |
| 06 | Ejecutó pruebas de uniformidad con ambas configuraciones en ambos lenguajes; ocho comparaciones de π y checksum. | OK |
| 07 | Coincidencia de secuencia inicial, conteos y estimaciones en cuatro tamaños N; tres gráficas. | OK |
| 08 | Comparación de los CSV con tolerancia 1e-9; cuatro gráficas. | OK |
| 09 | 46 000 filas de candidatos y seis filas de resumen coincidentes entre lenguajes. | OK |
| 10 | Ejecución sin GUI: nueve distribuciones, tabla y nueve gráficas. | OK |

**Alcance:** esta prueba no certifica por sí sola todas las exigencias académicas. La interacción con la interfaz de NetLogo 7 y las ventanas gráficas de escritorio debe comprobarse en una sesión gráfica. Las rutas web de APE 03 se probaron mediante Flask, no con interacción visual en un navegador. No se modificaron los modelos matemáticos originales; se añadió la exportación de las gráficas de APE 01 y 02 y una rutina de comprobación del portafolio. Los tiempos de ejecución y resultados con semillas automáticas pueden variar.

Para repetir la comprobación, seguir la instalación del [README general](../README.md) y ejecutar `bash scripts/comprobar.sh todos`.
