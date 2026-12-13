import 'package:flutter/material.dart';
import '../models/carrito.dart';
import '../services/api_service.dart';

class PagoPage extends StatefulWidget {
  const PagoPage({super.key});

  @override
  State<PagoPage> createState() => _PagoPageState();
}

class _PagoPageState extends State<PagoPage> {
  static const Color negro = Color(0xFF080706);
  static const Color tarjeta = Color(0xFF171513);
  static const Color dorado = Color(0xFFD4AF62);
  static const Color doradoClaro = Color(0xFFEBD49B);

  final ApiService _api = ApiService();
  String? _metodoSeleccionado;
  late Future<List<dynamic>> _metodosFuture;

  @override
  void initState() {
    super.initState();
    _metodosFuture = _api.obtenerMetodosPago();
  }

  void _mostrarAvisoPagoPresencial() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: tarjeta,
        title: const Text('Pago pendiente',
            style: TextStyle(color: doradoClaro, fontWeight: FontWeight.bold)),
        content: const Text(
          'La selección del método está preparada, pero KEFERA todavía no tiene conectada una pasarela de pago ni el registro completo del pedido. No se ha realizado ningún cobro. Solicita al personal del establecimiento que complete el pago.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('ENTENDIDO', style: TextStyle(color: dorado)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = Carrito.total();
    return Scaffold(
      backgroundColor: negro,
      appBar: AppBar(
        backgroundColor: negro,
        foregroundColor: doradoClaro,
        title: const Text('FINALIZAR CUENTA'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: tarjeta,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: dorado.withValues(alpha: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TOTAL A PAGAR',
                    style: TextStyle(color: Colors.white60, letterSpacing: 2)),
                const SizedBox(height: 8),
                Text('${total.toStringAsFixed(2)} €',
                    style: const TextStyle(color: doradoClaro,
                        fontSize: 34, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${Carrito.productos.length} productos en tu selección',
                    style: const TextStyle(color: Colors.white54)),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('ELIGE EL MÉTODO DE PAGO',
              style: TextStyle(color: doradoClaro, fontSize: 16,
                  fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          FutureBuilder<List<dynamic>>(
            future: _metodosFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(color: dorado),
                  ),
                );
              }
              if (snapshot.hasError) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: tarjeta,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'No se han podido cargar los métodos de pago. Comprueba la conexión e inténtalo de nuevo.',
                    style: TextStyle(color: Colors.white70),
                  ),
                );
              }
              final metodos = snapshot.data ?? [];
              if (metodos.isEmpty) {
                return const Text('No hay métodos de pago configurados.',
                    style: TextStyle(color: Colors.white70));
              }
              return Column(
                children: metodos.map((raw) {
                  final metodo = Map<String, dynamic>.from(raw);
                  final nombre = metodo['nombre']?.toString() ?? 'Método';
                  return Card(
                    color: tarjeta,
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: _metodoSeleccionado == nombre
                            ? dorado : Colors.white12,
                      ),
                    ),
                    child: RadioListTile<String>(
                      activeColor: dorado,
                      title: Text(nombre,
                          style: const TextStyle(color: Colors.white)),
                      value: nombre,
                      groupValue: _metodoSeleccionado,
                      onChanged: (value) => setState(
                          () => _metodoSeleccionado = value),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF211D16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: dorado),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'El pago online aún no está habilitado. Esta pantalla permite consultar y seleccionar el método, pero no procesa cobros.',
                    style: TextStyle(color: Colors.white70, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: _metodoSeleccionado == null
                  ? null : _mostrarAvisoPagoPresencial,
              style: ElevatedButton.styleFrom(
                backgroundColor: dorado,
                disabledBackgroundColor: Colors.white12,
                foregroundColor: negro,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('CONTINUAR',
                  style: TextStyle(fontWeight: FontWeight.bold,
                      letterSpacing: 1)),
            ),
          ),
        ],
      ),
    );
  }
}
