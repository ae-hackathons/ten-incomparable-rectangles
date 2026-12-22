"""Draw the ten-tile family at n = 34 and n = 44 (growing tiles shaded by direction) as SVG.

Colours have fixed meanings: central tile (grows both ways), width-growing tiles,
height-growing tiles. Numbers come from src/main.py (the checked construction).
"""

from __future__ import annotations

import argparse
from pathlib import Path

from main import family

CENTRAL, WIDE, TALL = "#e9c46a", "#8ecae6", "#b7e4c7"


def panel(n: int, ox: float, oy: float, size: float) -> list[str]:
    s = size / n
    out = [f'<text x="{ox}" y="{oy - 12}" font-family="sans-serif" font-size="18">n = {n}</text>']
    tiles = family(n)
    central = max(range(len(tiles)), key=lambda i: min(tiles[i][3], tiles[i][4]))
    for i, (x, y, _, w, h, _) in enumerate(tiles):
        colour = CENTRAL if i == central else (WIDE if w > h else TALL)
        # y grows upward in the construction; SVG y grows downward
        px, py = ox + x * s, oy + (n - y - h) * s
        out.append(f'<rect x="{px:.2f}" y="{py:.2f}" width="{w * s:.2f}" height="{h * s:.2f}" '
                   f'fill="{colour}" stroke="#222" stroke-width="1"/>')
        label = f"{min(w, h)}x{max(w, h)}"
        cx, cy = px + w * s / 2, py + h * s / 2
        size = 12 if min(w, h) * s >= 16 else 9
        rot = f' transform="rotate(-90 {cx:.2f} {cy:.2f})"' if w * s < 40 and h > w else ""
        out.append(f'<text x="{cx:.2f}" y="{cy + size / 2 - 1:.2f}" text-anchor="middle" '
                   f'font-family="sans-serif" font-size="{size}"{rot}>{label}</text>')
    return out


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    parts = ['<svg xmlns="http://www.w3.org/2000/svg" width="960" height="520" viewBox="0 0 960 520">',
             '<rect width="960" height="520" fill="white"/>']
    parts += panel(34, 30, 60, 400)
    parts += panel(44, 510, 60, 400)
    legend = [(CENTRAL, "central: grows in both directions"), (WIDE, "grows in width"),
              (TALL, "grows in height")]
    for i, (c, txt) in enumerate(legend):
        parts.append(f'<rect x="{30 + i * 300}" y="485" width="16" height="16" fill="{c}" stroke="#222"/>')
        parts.append(f'<text x="{52 + i * 300}" y="498" font-family="sans-serif" font-size="14">{txt}</text>')
    parts.append("</svg>")
    a.out.write_text("\n".join(parts) + "\n")
    print("wrote", a.out)


if __name__ == "__main__":
    main()
