
import 'package:flutter/material.dart';
import 'categoria_page.dart';

class SeccionesMenuPage extends StatelessWidget {
  const SeccionesMenuPage({super.key});

  static const Color dorado = Color(0xFFD4AF37);
  static const Color negro = Color(0xFF080706);

  final List<Map<String, dynamic>> secciones = const [
    {
      'nombre': 'COMIDA',
      'subtitulo': 'Los sabores del antiguo Egipto',
      'icono': Icons.restaurant_menu,
      'categorias': [
        {'nombre': 'Tesoros para Compartir', 'id': 1},
        {'nombre': 'Jardines del Nilo', 'id': 2},
        {'nombre': 'Hamburguesas de los Faraones', 'id': 3},
        {'nombre': 'Hornos de Menfis', 'id': 4},
        {'nombre': 'Pergaminos de Alejandría', 'id': 5},
        {'nombre': 'Carnes del Desierto', 'id': 6},
        {'nombre': 'Tesoros del Mar Rojo', 'id': 7},
        {'nombre': 'Dulces de la Reina', 'id': 8},
      ],
    },
    {
      'nombre': 'BEBIDAS',
      'subtitulo': 'Refrescos, zumos y cócteles',
      'icono': Icons.local_bar,
      'categorias': [
        {'nombre': 'Refrescos del Oasis', 'id': 9},
        {'nombre': 'Zumos del Nilo', 'id': 10},
        {'nombre': 'Batidos del Palacio', 'id': 11},
        {'nombre': 'Smoothies Sagrados', 'id': 12},
        {'nombre': 'Limonadas de Alejandría', 'id': 13},
        {'nombre': 'Cafés de Menfis', 'id': 14},
        {'nombre': 'Infusiones del Templo', 'id': 15},
        {'nombre': 'Cócteles de los Dioses', 'id': 16},
      ],
    },
    {
      'nombre': 'SHISHAS',
      'subtitulo': 'La esencia del Imperio',
      'icono': Icons.cloud_outlined,
      'categorias': [
        {'nombre': 'Shishas del Imperio', 'id': 21},
      ],
    },
  ];

  void abrirCategoria(
    BuildContext context,
    Map<String, dynamic> categoria,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoriaPage(
          idCategoria: categoria['id'] as int,
          nombreCategoria: categoria['nombre'] as String,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: negro,
      body: Stack(
        children: [
                Positioned.fill(
                child: Image.asset(
                  'assets/images/backgrounds/menu.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: negro,
                  ),
          ),
        ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.20),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo/logo.png',
                    width: 190,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'NUESTRA CARTA',
                    style: TextStyle(
                      color: dorado,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Descubre la experiencia Kefera',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 30),

                  ...secciones.map((seccion) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.68),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: dorado.withValues(alpha: 0.75),
                            width: 1,
                          ),
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            dividerColor: Colors.transparent,
                          ),
                          child: ExpansionTile(
                            leading: Icon(
                              seccion['icono'] as IconData,
                              color: dorado,
                              size: 28,
                            ),
                            title: Text(
                              seccion['nombre'] as String,
                              style: const TextStyle(
                                color: dorado,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            subtitle: Text(
                              seccion['subtitulo'] as String,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                            iconColor: dorado,
                            collapsedIconColor: dorado,
                            children: [
                              const Divider(
                                color: Color(0x66D4AF37),
                                indent: 18,
                                endIndent: 18,
                              ),

                              ...(seccion['categorias']
                                      as List<Map<String, dynamic>>)
                                  .map((categoria) {
                                return ListTile(
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 22,
                                  ),
                                  title: Text(
                                    categoria['nombre'] as String,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  trailing: const Icon(
                                    Icons.chevron_right,
                                    color: dorado,
                                  ),
                                  onTap: () {
                                    abrirCategoria(
                                      context,
                                      categoria,
                                    );
                                  },
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 30),

                  const Text(
                    'MADRID · KEFERA EXPERIENCE',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          Positioned(
            top: 8,
            left: 8,
            child: SafeArea(
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: dorado,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
