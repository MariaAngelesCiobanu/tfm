
import 'package:flutter/material.dart';
import 'secciones_menu_page.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'tipo_pago_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color dorado = Color(0xFFD6AD55);
  static const Color negro = Color(0xFF080706);

  void _abrirLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
    );
  }

  void _abrirRegistro(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: negro,
      body: Stack(
        children: [
          // FONDO EGIPCIO
          Positioned.fill(
            child: Image.asset(
              'assets/images/backgrounds/home.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),

          // CAPA OSCURA
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.25),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.20),
                    Colors.black.withValues(alpha: 0.55),
                  ],
                  stops: const [0.0, 0.35, 0.65, 1.0],
                ),
              ),
            ),
          ),

          // CONTENIDO PRINCIPAL
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // CABECERA
                          Row(
                            children: [
                              InkWell(
                                onTap: () => _abrirLogin(context),
                                borderRadius: BorderRadius.circular(30),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.person_outline,
                                      color: dorado,
                                      size: 27,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'MI CUENTA',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        letterSpacing: 1.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              PopupMenuButton<String>(
                                icon: const Icon(
                                  Icons.menu,
                                  color: dorado,
                                  size: 30,
                                ),
                                color: const Color(0xFF17120C),
                                onSelected: (value) {
                                  if (value == 'login') {
                                    _abrirLogin(context);
                                  } else if (value == 'registro') {
                                    _abrirRegistro(context);
                                  }
                                },
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'login',
                                    child: Text(
                                      'Iniciar sesión',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'registro',
                                    child: Text(
                                      'Crear cuenta',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 55),

                          // IDENTIDAD DE MARCA
                          Column(
                            children: [
                              const Text(
                                'KEFERA',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: dorado,
                                  fontSize: 46,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 9,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 20,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text(
                                'RESTAURANTE & LOUNGE',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 3.5,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 28),

                              Container(
                                width: 55,
                                height: 1,
                                color: dorado,
                              ),

                              const SizedBox(height: 22),

                              const Text(
                                'DONDE EL LUJO Y LA HISTORIA',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1.7,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                'SE ENCUENTRAN',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: dorado,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 4,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 65),

                          // GRUPO COMPLETO DE BOTONES
                          Transform.translate(
                            offset: const Offset(0, 60),
                            child: Column(
                              children: [
                                _GlassActionButton(
                                  icon: Icons.menu_book_outlined,
                                  title: 'EXPLORAR CARTA',
                                  subtitle:
                                      'Descubre nuestra selección gastronómica',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const SeccionesMenuPage(),
                                      ),
                                    );
                                  },
                                ),

                                const SizedBox(height: 12),

                                _GlassActionButton(
                                  icon: Icons.receipt_long_outlined,
                                  title: 'MI CUENTA / DIVIDIR PAGO',
                                  subtitle:
                                      'Consulta y divide tu cuenta',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const TipoPagoPage(),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),

                          // PIE DE PÁGINA
                          const Text(
                            'MADRID  ·  KEFERA EXPERIENCE',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: dorado,
                              fontSize: 10,
                              letterSpacing: 2.5,
                              shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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

// BOTÓN TRANSLÚCIDO
class _GlassActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _GlassActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const dorado = HomePage.dorado;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.48),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: dorado,
                size: 29,
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: dorado,
                        fontSize: 11,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right,
                color: dorado,
                size: 25,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
