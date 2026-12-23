"""Capa de vista: grafica de la practica."""

from pathlib import Path
import matplotlib.pyplot as plt

from datos.datos_clima import UMBRALES


class Graficas:

    # -----------------------------
    # Gráfica para las practicas
    # -----------------------------
    def indice_por_hora(self, original, ajustado):
        horas = [r["hora"] for r in original]

        plt.figure(figsize=(10, 5))
        plt.plot(horas, [r["indice"] for r in original], label="Modelo original")
        plt.plot(horas, [r["indice"] for r in ajustado], label="Modelo ajustado")
        for limite in UMBRALES:
            plt.axhline(
                y=limite,
                linestyle="--",
                label=f"Límite {limite}"
            )
        plt.xlabel("Hora")
        plt.ylabel("Índice de lluvia")
        plt.title("Índice de lluvia durante el día")
        plt.grid(True)
        plt.legend()

        destino = Path(__file__).resolve().parents[1] / "resultados"
        destino.mkdir(exist_ok=True)
        plt.tight_layout()
        plt.savefig(destino / "indice_lluvia.png", dpi=140)
        plt.show()
        plt.close()
