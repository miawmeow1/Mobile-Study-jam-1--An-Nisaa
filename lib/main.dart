import 'package:flutter/material.dart';
import 'halo.dart';
import 'profil.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Saya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3B82F6),
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Profil Peserta'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 2.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF9CA3AF),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SpotlightCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 36,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar inisial minimalis
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F2430),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2E3440),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        inisial,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFF3F4F6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 1. Sapaan menggunakan buatSapaan()
                    Text(
                      buatSapaan(profilUtama.nama.split(' ').first),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        color: Color(0xFF60A5FA),
                      ),
                    ),
                    const SizedBox(height: 6),

                    // 2. Nama lengkap
                    Text(
                      profilUtama.nama,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                        color: Color(0xFFF9FAFB),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // 3. Semester / Program Studi
                    Text(
                      'Semester ${profilUtama.semester} / ${profilUtama.programStudi}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Divider(color: Color(0xFF232834), height: 1),
                    const SizedBox(height: 20),

                    // Label Minat
                    const Text(
                      'MINAT UTAMA',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // 4. Daftar minat yang digabung dengan ' dan '
                    Text(
                      profilUtama.minat.join(' dan '),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFE5E7EB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget Interaktif: Spotlight Card
/// Sorotan cahaya halus mengikuti posisi kursor di atas kartu.
class SpotlightCard extends StatefulWidget {
  const SpotlightCard({super.key, required this.child});

  final Widget child;

  @override
  State<SpotlightCard> createState() => _SpotlightCardState();
}

class _SpotlightCardState extends State<SpotlightCard> {
  Offset? _pointerPosition;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        setState(() => _pointerPosition = event.localPosition);
      },
      onExit: (_) {
        setState(() => _pointerPosition = null);
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF161922),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF262B38),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Lapisan cahaya spotlight
              if (_pointerPosition != null)
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _SpotlightPainter(_pointerPosition!),
                    ),
                  ),
                ),
              widget.child,
            ],
          ),
        ),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.center);

  final Offset center;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF60A5FA).withValues(alpha: 0.14),
          Colors.transparent,
        ],
        radius: 0.85,
      ).createShader(
        Rect.fromCircle(center: center, radius: 220),
      );

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(covariant _SpotlightPainter oldDelegate) {
    return oldDelegate.center != center;
  }
}