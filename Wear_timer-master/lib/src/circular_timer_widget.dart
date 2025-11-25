import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Um timer circular simples, otimizado para telas pequenas (Wear OS).
///
/// - Toque único: inicia/pausa o timer.
/// - Toque longo: reseta o timer para a duração inicial.
///
/// [duration] define o tempo total do timer.
/// [onFinished] é chamado quando o timer chega a zero.
/// [size] define o tamanho do widget (largura/altura).
/// [strokeWidth] define a espessura do círculo de progresso.
/// [backgroundColor] é a cor do círculo de fundo.
/// [progressColor] é a cor do progresso.
/// [showTimeText] define se mostra o tempo restante no centro.
class CircularTimerWidget extends StatefulWidget {
  final Duration duration;
  final VoidCallback? onFinished;
  final double size;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;
  final bool showTimeText;

  const CircularTimerWidget({
    super.key,
    required this.duration,
    this.onFinished,
    this.size = 120,
    this.strokeWidth = 6,
    this.backgroundColor = const Color(0xFF424242),
    this.progressColor = Colors.tealAccent,
    this.showTimeText = true,
  });

  @override
  State<CircularTimerWidget> createState() => _CircularTimerWidgetState();
}

class _CircularTimerWidgetState extends State<CircularTimerWidget> {
  late Duration _remaining;
  Timer? _timer;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _remaining = widget.duration;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isRunning) {
      _pause();
    } else {
      _start();
    }
  }

  void _start() {
    if (_remaining <= Duration.zero) {
      setState(() {
        _remaining = widget.duration;
      });
    }

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        if (_remaining > const Duration(seconds: 1)) {
          _remaining -= const Duration(seconds: 1);
        } else {
          _remaining = Duration.zero;
          _isRunning = false;
          t.cancel();
          widget.onFinished?.call();
        }
      });
    });

    setState(() {
      _isRunning = true;
    });
  }

  void _pause() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _remaining = widget.duration;
      _isRunning = false;
    });
  }

  double get _progress {
    if (widget.duration.inMilliseconds == 0) return 0;
    return _remaining.inMilliseconds / widget.duration.inMilliseconds;
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleTimer,
      onLongPress: _reset,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(widget.size, widget.size),
              painter: _CircularTimerPainter(
                progress: _progress,
                backgroundColor: widget.backgroundColor,
                progressColor: widget.progressColor,
                strokeWidth: widget.strokeWidth,
              ),
            ),
            if (widget.showTimeText)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _formatDuration(_remaining),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isRunning ? 'Pausar' : 'Iniciar',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _CircularTimerPainter extends CustomPainter {
  final double progress; // 0.0 → 1.0
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  _CircularTimerPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Fundo completo (círculo)
    canvas.drawCircle(center, radius, backgroundPaint);

    // Arco de progresso (começa no topo)
    final startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularTimerPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
