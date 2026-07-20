import 'dart:math';
import 'package:flutter/material.dart';

class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key, required this.isPlay});

  final bool isPlay;

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<_ConfettiParticle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    if (widget.isPlay) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ConfettiOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlay && !oldWidget.isPlay) {
      _controller.repeat();
    } else if (!widget.isPlay && oldWidget.isPlay) {
      _controller.stop();
      _particles.clear();
    }
  }

  void _spawnParticles(Size size) {
    if (_particles.length >= 100) return;

    for (int i = 0; i < 3; i++) {
      // Left side shooting right-up
      _particles.add(
        _ConfettiParticle(
          x: 0,
          y: size.height * 0.8,
          vx: _random.nextDouble() * 8 + 4,
          vy: -(_random.nextDouble() * 12 + 10),
          color: _randomColor(),
          size: _random.nextDouble() * 6 + 6,
          rotation: _random.nextDouble() * 2 * pi,
          rotationSpeed: _random.nextDouble() * 0.15 - 0.07,
        ),
      );
      // Right side shooting left-up
      _particles.add(
        _ConfettiParticle(
          x: size.width,
          y: size.height * 0.8,
          vx: -(_random.nextDouble() * 8 + 4),
          vy: -(_random.nextDouble() * 12 + 10),
          color: _randomColor(),
          size: _random.nextDouble() * 6 + 6,
          rotation: _random.nextDouble() * 2 * pi,
          rotationSpeed: _random.nextDouble() * 0.15 - 0.07,
        ),
      );
    }
  }

  Color _randomColor() {
    final colors = [
      Colors.redAccent,
      Colors.blueAccent,
      Colors.greenAccent,
      Colors.yellowAccent,
      Colors.pinkAccent,
      Colors.purpleAccent,
      Colors.orangeAccent,
    ];
    return colors[_random.nextInt(colors.length)];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isPlay) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        _spawnParticles(size);

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            _updateParticles(size);
            return CustomPaint(
              size: size,
              painter: _ConfettiPainter(particles: _particles),
            );
          },
        );
      },
    );
  }

  void _updateParticles(Size size) {
    const gravity = 0.35;
    for (int i = _particles.length - 1; i >= 0; i--) {
      final p = _particles[i];
      p.x += p.vx;
      p.y += p.vy;
      p.vy += gravity; // Gravity pull down
      p.vx *= 0.98; // Friction
      p.rotation += p.rotationSpeed;

      if (p.y > size.height + 20 || p.x < -20 || p.x > size.width + 20) {
        _particles.removeAt(i);
      }
    }
  }
}

class _ConfettiParticle {
  _ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
  });

  double x;
  double y;
  double vx;
  double vy;
  final Color color;
  final double size;
  double rotation;
  final double rotationSpeed;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({required this.particles});

  final List<_ConfettiParticle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (final p in particles) {
      paint.color = p.color;
      canvas.save();
      canvas.translate(p.x, p.y);
      canvas.rotate(p.rotation);

      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: p.size,
          height: p.size * 1.5,
        ),
        paint,
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) => true;
}
