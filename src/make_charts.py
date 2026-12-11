"""Build the README charts from the CSV results."""
from pathlib import Path
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
RES, OUT = ROOT / "results", ROOT / "charts"
BLUE, GREY = "#1F4E79", "#9AA5B1"
plt.rcParams.update({"figure.dpi": 150, "font.size": 10, "axes.spines.top": False,
                     "axes.spines.right": False, "axes.grid": True, "grid.color": "#E5E5E5"})


def save(fig, name):
    fig.tight_layout()
    fig.savefig(OUT / name, bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    OUT.mkdir(exist_ok=True)

    m = pd.read_csv(RES / "03_monthly_trend_moving_average.csv")
    fig, ax = plt.subplots(figsize=(9, 3.8))
    ax.bar(m["month"], m["revenue"], color=GREY, label="Monthly revenue")
    ax.plot(m["month"], m["moving_avg_3m"], color=BLUE, lw=2, label="3-month moving average")
    ax.set_xticks(m["month"][::6])
    ax.tick_params(axis="x", rotation=45)
    ax.set_ylabel("Revenue ($)")
    ax.set_title("Monthly revenue, 2021-2025", loc="left", fontweight="bold")
    ax.legend(frameon=False)
    save(fig, "01_monthly_revenue.png")

    c = pd.read_csv(RES / "04_revenue_by_country.csv").head(10).iloc[::-1]
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.barh(c["country"], c["revenue"], color=BLUE)
    for i, (v, s) in enumerate(zip(c["revenue"], c["revenue_share_pct"])):
        ax.text(v + 5, i, f"{s}%", va="center", fontsize=8)
    ax.set_xlabel("Revenue ($)")
    ax.set_title("Top 10 countries by revenue", loc="left", fontweight="bold")
    save(fig, "02_revenue_by_country.png")

    g = pd.read_csv(RES / "07_genre_performance.csv").head(8).iloc[::-1]
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.barh(g["genre"], g["revenue_share_pct"], color=BLUE)
    ax.set_xlabel("Share of revenue (%)")
    ax.set_title("Top 8 genres by share of revenue", loc="left", fontweight="bold")
    save(fig, "03_genre_share.png")

    b = pd.read_csv(RES / "15_basket_size.csv")
    fig, ax = plt.subplots(figsize=(7, 3.8))
    x = range(len(b))
    ax.bar([i - 0.2 for i in x], b["invoice_share_pct"], width=0.4, color=GREY, label="Share of invoices")
    ax.bar([i + 0.2 for i in x], b["revenue_share_pct"], width=0.4, color=BLUE, label="Share of revenue")
    ax.set_xticks(list(x), b["basket_size"])
    ax.set_ylabel("%")
    ax.set_title("Basket size: invoices vs revenue", loc="left", fontweight="bold")
    ax.legend(frameon=False)
    save(fig, "04_basket_size.png")
    print("Charts saved to charts/")


if __name__ == "__main__":
    main()
