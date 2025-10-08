import 'package:flutter/material.dart';

/// ==================== PALETA DE MARCA ====================
const kNavy  = Color(0xFF1F2E3A);
const kNavy2 = Color(0xFF2C3E50);
const kRed   = Color(0xFFD1493F);
const kBg    = Color(0xFFF3F5F9);

void main() => runApp(const TradexApp());

/// ==================== APP ROOT ====================
class TradexApp extends StatelessWidget {
  const TradexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TRADEX Logística',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(seedColor: kNavy),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF111827)),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF374151)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: kNavy,
            foregroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            minimumSize: const Size.fromHeight(48),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: kNavy, width: 1.6),
          ),
          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

/// ==================== LOGIN SCREEN ====================
/// Responsive:
/// - Ancho >= 900 px: tarjeta con panel izquierdo (marca) + derecho (form).
/// - Ancho < 900 px: apila logo arriba y formulario abajo.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, cs) {
        final wide = cs.maxWidth >= 900;
        final card = ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040, maxHeight: 640),
          child: Card(
            elevation: 10,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: wide
                ? Row(
                    children: const [
                      Expanded(child: _BrandPanel()),
                      Expanded(child: _LoginPanel()),
                    ],
                  )
                : const _LoginStacked(),
          ),
        );

        return Center(child: Padding(padding: const EdgeInsets.all(20), child: card));
      },
    );
  }
}

/// ==================== BRAND PANEL (izquierda) ====================
class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kNavy, kNavy2],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decor: líneas diagonales sutiles
          Positioned.fill(
            child: Opacity(
              opacity: .08,
              child: CustomPaint(painter: _DiagonalPainter()),
            ),
          ),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Si tienes el logo, descomenta y agrega en pubspec:
                // Image.asset('assets/tradex_logo.png', height: 56),
                const Icon(Icons.local_shipping_rounded, color: Colors.white, size: 48),
                const SizedBox(width: 14),
                const Text(
                  'TRADEX LOGISTIC',
                  style: TextStyle(
                    color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          const Positioned(
            bottom: 16, left: 16, right: 16,
            child: _BrandBullets(),
          ),
        ],
      ),
    );
  }
}

/// Puntos de valor (opcional) para dar profesionalismo.
class _BrandBullets extends StatelessWidget {
  const _BrandBullets();
  @override
  Widget build(BuildContext context) {
    Widget item(IconData i, String t) => Row(
      children: [
        Icon(i, color: Colors.white, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(t,
          style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.2))),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        item(Icons.route, 'Gestión de rutas y despachos en tiempo real'),
        const SizedBox(height: 6),
        item(Icons.inventory_2, 'Control de inventario y trazabilidad'),
        const SizedBox(height: 6),
        item(Icons.shield, 'Seguridad y cumplimiento para tu operación'),
      ],
    );
  }
}

/// ==================== LOGIN PANEL (derecha) ====================
class _LoginPanel extends StatelessWidget {
  const _LoginPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F7FF), // muy claro, profesional
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: const _LoginForm(),
    );
  }
}

/// Versión apilada para móviles.
class _LoginStacked extends StatelessWidget {
  const _LoginStacked();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SizedBox(
          height: 180,
          child: _BrandPanel(),
        ),
        _LoginPanel(),
      ],
    );
  }
}

/// ==================== FORMULARIO ====================
class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = _formKey.currentState?.validate() ?? false;
    if (!ok) return;

    setState(() => _loading = true);

    // === Aquí se conecta al backend (stub simulado) ===
    final err = await AuthService.login(_userCtrl.text.trim(), _passCtrl.text);

    if (!mounted) return;
    setState(() => _loading = false);

    if (err == null) {
      // Navega a Home (placeholder)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sesión iniciada ✅')),
      );
      // Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: kRed, content: Text(err)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = Theme.of(context).textTheme.bodyMedium!
        .copyWith(color: const Color(0xFF4B5563), fontWeight: FontWeight.w600);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Iniciar sesión', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),

          Text('Usuario', style: label),
          const SizedBox(height: 8),
          TextFormField(
            controller: _userCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(hintText: 'correo o usuario'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Ingresa tu usuario' : null,
          ),

          const SizedBox(height: 16),

          Text('Contraseña', style: label),
          const SizedBox(height: 8),
          TextFormField(
            controller: _passCtrl,
            obscureText: _obscure,
            decoration: InputDecoration(
              hintText: '••••••••',
              suffixIcon: IconButton(
                tooltip: _obscure ? 'Mostrar' : 'Ocultar',
                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
            validator: (v) =>
                (v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null,
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                      height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Iniciar sesión'),
            ),
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {/* TODO: recuperar */},
                child: const Text('¿Olvidaste tu contraseña?'),
              ),
              TextButton(
                onPressed: () {/* TODO: crear cuenta (si aplica) */},
                child: const Text('Crear cuenta'),
              ),
            ],
          ),

          const SizedBox(height: 8),
          const _FooterLegal(),
        ],
      ),
    );
  }
}

/// Aviso legal / versión.
class _FooterLegal extends StatelessWidget {
  const _FooterLegal();
  @override
  Widget build(BuildContext context) {
    return Text(
      'Al iniciar sesión aceptas nuestros Términos y Política de Privacidad • v1.0.0',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color(0xFF6B7280)),
    );
  }
}

/// ==================== PINTURA DECORATIVA ====================
/// Líneas diagonales sutiles para el panel de marca.
class _DiagonalPainter extends CustomPainter {
  const _DiagonalPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.2;
    for (double y = -size.height; y < size.height * 2; y += 36) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 120), p);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// ==================== AUTH SERVICE (STUB) ====================
/// Sustituye por tu llamada real a backend. Si (demo/demo) => OK.
class AuthService {
  static Future<String?> login(String user, String pass) async {
    await Future.delayed(const Duration(milliseconds: 900)); // simulación red
    if (user.toLowerCase() == 'demo' && pass == 'demo') return null;
    return 'Credenciales inválidas';
  }
}


