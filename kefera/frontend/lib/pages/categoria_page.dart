
import 'package:flutter/material.dart';
import '../models/carrito.dart';
import '../services/api_service.dart';
import 'burger_detail_page.dart';
import 'carrito_page.dart';

class CategoriaPage extends StatefulWidget {
  final int idCategoria;
  final String nombreCategoria;

  const CategoriaPage({
    super.key,
    required this.idCategoria,
    required this.nombreCategoria,
  });

  @override
  State<CategoriaPage> createState() => _CategoriaPageState();
}

class _CategoriaPageState extends State<CategoriaPage> {
  final ApiService apiService = ApiService();
  late Future<List<dynamic>> productosFuture;

  static const Color negro = Color(0xFF090909);
  static const Color negroTarjeta = Color(0xFF171513);
  static const Color dorado = Color(0xFFD4AF62);
  static const Color doradoClaro = Color(0xFFEBD49B);

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  void _cargarProductos() {
    productosFuture =
        apiService.obtenerProductosPorCategoria(widget.idCategoria);
  }

  Future<void> _reintentar() async {
    setState(() {
      _cargarProductos();
    });
  }

  String obtenerImagen(String nombre) {
    switch (nombre.toLowerCase().trim()) {
      case 'bestia del nilo':
        return 'assets/images/products/burgers/bestia_del_nilo.jpg';

      case 'faraón supremo':
        return 'assets/images/products/burgers/faraon_supremo.jpg';

      case 'guardián de anubis':
        return 'assets/images/products/burgers/guardian_anubis.jpg';

      case 'ojo de horus':
        return 'assets/images/products/burgers/ojo_horus.jpg';

      case 'reina cleopatra':
        return 'assets/images/products/burgers/reina_cleopatra.jpg';

      case 'trono de ra':
        return 'assets/images/products/burgers/trono_ra.jpg';

      default:
        return 'assets/images/logo/logo.png';
    }
  }

  void _anadirAlCarrito(dynamic producto) {
    Carrito.agregar(producto);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Producto añadido a tu selección',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF29231A),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: dorado, width: 0.5),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _imagenProducto(String nombre) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.asset(
        obtenerImagen(nombre),
        width: 112,
        height: 112,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 112,
            height: 112,
            color: const Color(0xFF24211C),
            child: const Icon(
              Icons.restaurant,
              color: dorado,
              size: 38,
            ),
          );
        },
      ),
    );
  }

  Widget _tarjetaProducto(dynamic producto) {
    final String nombre = producto['nombre']?.toString() ?? 'Producto';
    final String precio = producto['precio']?.toString() ?? '--';

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: negroTarjeta,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: dorado.withValues(alpha: 0.35),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _imagenProducto(nombre),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nombre.toUpperCase(),
                        style: const TextStyle(
                          color: doradoClaro,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '$precio €',
                        style: const TextStyle(
                          color: dorado,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 1,
                        width: 45,
                        color: dorado.withValues(alpha: 0.6),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _anadirAlCarrito(producto),
                    icon: const Icon(Icons.add_shopping_cart, size: 17),
                    label: const Text(
                      'AÑADIR',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: doradoClaro,
                      side: const BorderSide(color: dorado),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                if (widget.idCategoria == 3) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BurgerDetailPage(
                              idProducto: producto['idProducto'],
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: dorado,
                        foregroundColor: negro,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'VER DETALLE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _estadoVacio() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 110),
        Icon(
          Icons.inventory_2_outlined,
          color: dorado,
          size: 55,
        ),
        SizedBox(height: 18),
        Center(
          child: Text(
            'PRÓXIMAMENTE',
            style: TextStyle(
              color: doradoClaro,
              fontSize: 18,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 8),
        Center(
          child: Text(
            'Todavía no hay productos en esta sección.',
            style: TextStyle(color: Colors.white60),
          ),
        ),
      ],
    );
  }

  Widget _estadoError() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(30),
      children: [
        const SizedBox(height: 90),
        const Icon(
          Icons.cloud_off_outlined,
          color: dorado,
          size: 55,
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'NO SE HA PODIDO CARGAR',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: doradoClaro,
              fontSize: 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Comprueba la conexión e inténtalo de nuevo.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 22),
        Center(
          child: ElevatedButton.icon(
            onPressed: _reintentar,
            icon: const Icon(Icons.refresh),
            label: const Text('REINTENTAR'),
            style: ElevatedButton.styleFrom(
              backgroundColor: dorado,
              foregroundColor: negro,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: negro,
      appBar: AppBar(
        backgroundColor: negro,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Abrir carrito',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CarritoPage()),
              ).then((_) {
                if (mounted) setState(() {});
              });
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_bag_outlined, color: doradoClaro),
                if (Carrito.productos.isNotEmpty)
                  Positioned(
                    right: -7,
                    top: -7,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: dorado, shape: BoxShape.circle),
                      child: Text(
                        Carrito.productos.fold<int>(0, (total, item) => total + item.cantidad).toString(),
                        style: const TextStyle(color: negro, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
        iconTheme: const IconThemeData(color: dorado),
        title: Text(
          widget.nombreCategoria.toUpperCase(),
          style: const TextStyle(
            color: doradoClaro,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Ver carrito',
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: dorado,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CarritoPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  dorado.withValues(alpha: 0.8),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: productosFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 35,
                          height: 35,
                          child: CircularProgressIndicator(
                            color: dorado,
                            strokeWidth: 2,
                          ),
                        ),
                        SizedBox(height: 18),
                        Text(
                          'PREPARANDO LA CARTA...',
                          style: TextStyle(
                            color: doradoClaro,
                            fontSize: 12,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return _estadoError();
                }

                final productos = snapshot.data ?? [];

                if (productos.isEmpty) {
                  return _estadoVacio();
                }

                return RefreshIndicator(
                  color: dorado,
                  backgroundColor: negroTarjeta,
                  onRefresh: _reintentar,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 30),
                    itemCount: productos.length,
                    itemBuilder: (context, index) {
                      return _tarjetaProducto(productos[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
