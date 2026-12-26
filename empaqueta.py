"""python empaqueta.py -> taller-de-videos.zip con lo que hay en taller/, dentro de una carpeta. Antes corre: node prueba.mjs"""
import re
import zipfile
from pathlib import Path

T = Path(__file__).parent / "taller"
archivos = sorted(f for f in T.rglob("*") if f.is_file())
for f in archivos:
    if f.suffix != ".jpg":
        assert not re.search(rb"C:\\+Users\\+(?!vos)|/Users/|/home/", f.read_bytes()), f"ruta personal en {f}"
with zipfile.ZipFile(T.parent / "taller-de-videos.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for f in archivos:
        z.write(f, "taller-de-videos/" + f.relative_to(T).as_posix())
print(len(archivos), "archivos")
