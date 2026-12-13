import 'package:flutter/material.dart';
import '../models/carrito.dart';
import 'pago_page.dart';
import 'division_cuenta_page.dart';

class TipoPagoPage extends StatelessWidget {
  const TipoPagoPage({super.key});

  static const Color negro = Color(0xFF080706);
  static const Color dorado = Color(0xFFD4AF62);
  static const Color doradoClaro = Color(0xFFEBD49B);

  @override
  Widget build(BuildContext context) {
    final total = Carrito.total();
    return Scaffold(
      backgroundColor: negro,
      appBar: AppBar(
        backgroundColor: negro,
        foregroundColor: doradoClaro,
        title: const Text('TU CUENTA'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_balance_wallet_outlined,
                size: 76, color: dorado),
            const SizedBox(height: 22),
            const Text('¿CÓMO QUIERES CONTINUAR?',
                textAlign: TextAlign.center,
                style: TextStyle(color: doradoClaro, fontSize: 21,
                    fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            const SizedBox(height: 12),
            Text('Total de la cuenta: ${total.toStringAsFixed(2)} €',
                style: const TextStyle(color: Colors.white70, fontSize: 17)),
            const SizedBox(height: 36),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.credit_card),
                label: const Text('PAGO ÚNICO'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: dorado,
                  foregroundColor: negro,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: total <= 0 ? null : () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PagoPage()));
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.groups),
                label: const Text('DIVIDIR CUENTA'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: doradoClaro,
                  side: const BorderSide(color: dorado),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: total <= 0 ? null : () {
                  Navigator.push(context, MaterialPageRoute(
                      builder: (_) => const DivisionCuentaPage()));
                },
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Puedes pagar la cuenta completa o repartir las consumiciones entre los comensales.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
