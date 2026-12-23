from pathlib import Path


import matplotlib.pyplot as plt


class Graficas:

    def comparar_modelos(self, resultados):
        plt.figure(figsize=(10, 5))
        for nombre, (tiempo, poblacion) in resultados.items():
            plt.plot(tiempo, poblacion, label=nombre)
        plt.xlabel("Tiempo")
        plt.ylabel("Población")
        plt.title("Comparación de modelos de crecimiento poblacional")
        plt.grid(True)
        plt.legend()

        destino = Path(__file__).resolve().parents[1] / "resultados"
        destino.mkdir(exist_ok=True)
        plt.tight_layout()
        plt.savefig(destino / "comparacion_modelos.png", dpi=140)
        plt.show()
        plt.close()
