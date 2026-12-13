import 'package:flutter/material.dart';
import '../models/carrito.dart';
import 'tipo_pago_page.dart';

class CarritoPage extends StatefulWidget {
  const CarritoPage({super.key});

  @override
  State<CarritoPage> createState() => _CarritoPageState();
}

class _CarritoPageState extends State<CarritoPage> {
  static const Color negro = Color(0xFF080706);
  static const Color tarjeta = Color(0xFF171513);
  static const Color dorado = Color(0xFFD4AF62);
  static const Color doradoClaro = Color(0xFFEBD49B);

  @override
  Widget build(BuildContext context) {
    final productos = Carrito.productos;
    return Scaffold(
      backgroundColor: negro,
      appBar: AppBar(
        backgroundColor: negro,
        foregroundColor: doradoClaro,
        title: const Text('MI SELECCIÓN'),
      ),
      body: productos.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.shopping_bag_outlined, color: dorado, size: 76),
                    const SizedBox(height: 20),
                    const Text('TU CARRITO ESTÁ VACÍO',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: doradoClaro, fontSize: 18,
                            fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                    const SizedBox(height: 10),
                    const Text('Explora nuestra carta y añade tus platos favoritos.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white60)),
                    const SizedBox(height: 24),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('VOLVER A LA CARTA'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: doradoClaro,
                        side: const BorderSide(color: dorado),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(14),
                    itemCount: productos.length,
                    itemBuilder: (context, index) {
                      final item = productos[index];
                      final nombre = item.producto['nombre']?.toString() ?? 'Producto';
                      final precio = (item.producto['precio'] as num).toDouble();
                      return Card(
                        color: tarjeta,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: dorado.withValues(alpha: 0.35)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: Color(0xFF29231A),
                                child: Icon(Icons.restaurant, color: dorado),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(nombre, style: const TextStyle(
                                      color: doradoClaro, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 5),
                                    Text('${precio.toStringAsFixed(2)} € / unidad',
                                        style: const TextStyle(color: Colors.white60)),
                                    Text('Subtotal: ${item.subtotal.toStringAsFixed(2)} €',
                                        style: const TextStyle(color: dorado,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () => setState(() => Carrito.disminuir(item)),
                                        icon: const Icon(Icons.remove_circle_outline, color: doradoClaro),
                                      ),
                                      Text('${item.cantidad}', style: const TextStyle(color: Colors.white)),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () => setState(() => Carrito.aumentar(item)),
                                        icon: const Icon(Icons.add_circle_outline, color: doradoClaro),
                                      ),
                                    ],
                                  ),
                                  TextButton(
                                    onPressed: () => setState(() => Carrito.eliminar(item)),
                                    child: const Text('ELIMINAR',
                                        style: TextStyle(color: Colors.redAccent, fontSize: 11)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  decoration: BoxDecoration(
                    color: tarjeta,
                    border: Border(top: BorderSide(color: dorado.withValues(alpha: 0.5))),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Expanded(child: Text('TOTAL',
                                style: TextStyle(color: Colors.white70, letterSpacing: 2))),
                            Text('${Carrito.total().toStringAsFixed(2)} €',
                                style: const TextStyle(color: doradoClaro,
                                    fontSize: 25, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (_) => const TipoPagoPage()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: dorado,
                              foregroundColor: negro,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('CONTINUAR AL PAGO',
                                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
