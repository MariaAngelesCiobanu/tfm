
from pathlib import Path

import pandas as pd
from sklearn.preprocessing import StandardScaler
from sklearn.metrics.pairwise import euclidean_distances


# 1. Cargar el catálogo Gold
BASE_DIR = Path(__file__).resolve().parent.parent
RUTA_CATALOGO = BASE_DIR / "data" / "gold" / "catalogo_gold.csv"

df = pd.read_csv(RUTA_CATALOGO)

print("Catálogo cargado correctamente")
print(f"Número de productos: {len(df)}")


# 2. Seleccionar el producto de referencia
producto_id = 1  # Cleopatra

producto = df[df["producto_id"] == producto_id]

if producto.empty:
    raise ValueError("No se ha encontrado el producto seleccionado.")

nombre_producto = producto.iloc[0]["nombre"]
categoria = producto.iloc[0]["categoria"]

print(f"\nProducto de referencia: {nombre_producto}")


# 3. Buscar productos similares de la misma categoría
productos_categoria = df[df["categoria"] == categoria].copy()

variables = ["precio", "calorias", "tiempo_preparacion"]

escalador = StandardScaler()
datos_escalados = escalador.fit_transform(productos_categoria[variables])

distancias = euclidean_distances(datos_escalados)

indice_producto = productos_categoria.index.get_loc(producto.index[0])

productos_categoria["distancia"] = distancias[indice_producto]

recomendaciones = (
    productos_categoria[productos_categoria["producto_id"] != producto_id]
    .sort_values("distancia")
)

print("\nPRODUCTOS SIMILARES:")
print(
    recomendaciones[
        ["nombre", "precio", "distancia"]
    ].head(5).to_string(index=False)
)


# 4. Propuesta de producto complementario
complementarios = df[
    df["categoria"].str.contains("Limonadas", case=False, na=False)
]

print("\nPROPUESTA COMPLEMENTARIA:")

if not complementarios.empty:
    print(
        complementarios[
            ["nombre", "precio"]
        ].head(3).to_string(index=False)
    )
else:
    print("No se han encontrado productos complementarios.")


# 5. Conclusión
print("\nEXPERIMENTO FINALIZADO")
print(f"Producto analizado: {nombre_producto}")
print("La similitud se calcula mediante precio, calorías y tiempo.")
print("La recomendación complementaria utiliza una regla de negocio.")
