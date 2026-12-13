
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';

  static const Duration timeout = Duration(seconds: 10);

  Future<http.Response> _get(String endpoint) async {
    try {
      return await http
          .get(Uri.parse('$baseUrl$endpoint'))
          .timeout(timeout);
    } catch (e) {
      throw Exception('Error de conexión con el servidor: $e');
    }
  }

  Future<List<dynamic>> obtenerProductos() async {
    final response = await _get('/productos');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Error cargando productos: ${response.statusCode}');
  }

  Future<dynamic> obtenerDetalleProducto(int id) async {
    final response = await _get('/productos/$id/detalle');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Error cargando detalle');
  }

  Future<List<dynamic>> obtenerProductosPorCategoria(
      int idCategoria) async {
    final response = await _get('/productos/categoria/$idCategoria');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Error cargando productos: ${response.statusCode}');
  }

  Future<List<dynamic>> obtenerCategorias() async {
    final response = await _get('/categorias');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Error cargando categorías');
  }

  Future<List<dynamic>> obtenerRecomendaciones(int id) async {
    final response = await _get('/recomendaciones/$id');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Error cargando recomendaciones');
  }

  Future<List<dynamic>> obtenerMetodosPago() async {
    final response = await _get('/metodos-pago');
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Error cargando métodos de pago: ${response.statusCode}');
  }

  Future<Map<String, dynamic>?> obtenerCuentaCompartida(
      int numeroMesa) async {
    final response = await _get('/cuentas-compartidas/mesa/$numeroMesa');

    if (response.statusCode == 404) return null;

    if (response.statusCode == 200) {
      return Map<String, dynamic>.from(jsonDecode(response.body));
    }

    throw Exception('Error recuperando la cuenta compartida');
  }

  Future<void> guardarCuentaCompartida(
      int numeroMesa, Map<String, dynamic> datos) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/cuentas-compartidas/mesa/$numeroMesa'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(datos),
        )
        .timeout(timeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Error guardando la cuenta compartida');
    }
  }

  Future<void> cerrarCuentaCompartida(int numeroMesa) async {
    final response = await http
        .delete(
          Uri.parse('$baseUrl/cuentas-compartidas/mesa/$numeroMesa'),
        )
        .timeout(timeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Error cerrando la cuenta compartida');
    }
  }
}
