class CarritoItem {
  final Map<String, dynamic> producto;
  int cantidad;

  CarritoItem({
    required this.producto,
    this.cantidad = 1,
  });

  double get precioUnitario {
    final raw = producto["precio"];
    if (raw is num) return raw.toDouble();
    return double.tryParse(raw?.toString().replaceAll(',', '.') ?? '') ?? 0;
  }

  double get subtotal => precioUnitario * cantidad;
}

class Carrito {
  static final List<CarritoItem> productos = [];

  static dynamic _idProducto(Map<String, dynamic> producto) {
    return producto["idProducto"] ??
        producto["id_producto"] ??
        producto["id"];
  }

  static void agregar(Map<String, dynamic> producto) {
    final id = _idProducto(producto);
    for (final item in productos) {
      final idExistente = _idProducto(item.producto);
      if (id != null && idExistente != null &&
          id.toString() == idExistente.toString()) {
        item.cantidad++;
        return;
      }
    }

    productos.add(CarritoItem(producto: producto));
  }

  static void eliminar(CarritoItem item) {
    productos.remove(item);
  }

  static void aumentar(CarritoItem item) {
    item.cantidad++;
  }

  static void disminuir(CarritoItem item) {
    if (item.cantidad > 1) {
      item.cantidad--;
    } else {
      productos.remove(item);
    }
  }

  static double total() {
    return productos.fold<double>(0, (total, item) => total + item.subtotal);
  }

  static void vaciar() {
    productos.clear();
  }
}
