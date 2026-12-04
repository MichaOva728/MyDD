"""Copia ../MyDD/index.html (o la ruta que indiques) a app/src/main/assets/index.html
y le añade el puente de Android. Ejecútalo cada vez que cambies el index.html de escritorio."""
import os
import sys

aqui = os.path.dirname(os.path.abspath(__file__))
origen = sys.argv[1] if len(sys.argv) > 1 else os.path.join(aqui, "..", "MyDD", "index.html")
destino = os.path.join(aqui, "app", "src", "main", "assets", "index.html")
with open(origen, encoding="utf-8") as f:
    html = f.read()
etiqueta = '<script src="android-bridge.js"></script>'
if etiqueta not in html:
    meta = '<meta charset="utf-8">'
    if meta in html:
        html = html.replace(meta, meta + "\n" + etiqueta, 1)
    elif "<head>" in html:
        html = html.replace("<head>", "<head>\n" + etiqueta, 1)
    else:
        sys.exit("No se encontró <head> en el index.html")
with open(destino, "w", encoding="utf-8", newline="") as f:
    f.write(html)
print("OK ->", destino)
