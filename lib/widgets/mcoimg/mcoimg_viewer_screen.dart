import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import 'mcoimg_renderer.dart';

/// Opens [result] full screen, with pinch/scroll zoom.
Future<void> openMcoimgViewer(
  BuildContext context, {
  required McoimgDecodeResult result,
  String? title,
  VoidCallback? onSavePng,
  VoidCallback? onCopy,
}) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => McoimgViewerScreen(
        result: result,
        title: title,
        onSavePng: onSavePng,
        onCopy: onCopy,
      ),
    ),
  );
}

/// Full-screen MCOimg view: the picture scaled to fit, zoomable up to 16×
/// with nearest-neighbour raster pixels, over a transparency checkerboard.
class McoimgViewerScreen extends StatelessWidget {
  const McoimgViewerScreen({
    super.key,
    required this.result,
    this.title,
    this.onSavePng,
    this.onCopy,
  });

  final McoimgDecodeResult result;
  final String? title;
  final VoidCallback? onSavePng;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Light system bar icons over the black viewer, whatever the app theme.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          centerTitle: true,
          title: title == null ? null : Text(title!),
          actions: [
            if (onSavePng != null)
              IconButton(
                tooltip: l10n.mcoimg_saveAsPng,
                onPressed: onSavePng,
                icon: const Icon(Icons.download_outlined),
              ),
            if (onCopy != null)
              IconButton(
                tooltip: l10n.mcoimg_copyPayload,
                onPressed: onCopy,
                icon: const Icon(Icons.copy_outlined),
              ),
          ],
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final side = math.max(
                64.0,
                math.min(constraints.maxWidth, constraints.maxHeight) - 32,
              );
              return InteractiveViewer(
                maxScale: 16,
                child: Center(
                  child: McoimgCheckerboardFrame(
                    child: McoimgRender(
                      result: result,
                      maxSize: side,
                      showCheckerboard: false,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Draws a transparency checkerboard behind [child] (raster and vector
/// alike), sized to the child.
class McoimgCheckerboardFrame extends StatelessWidget {
  const McoimgCheckerboardFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: McoimgCheckerboardPainter(
              light: scheme.surfaceContainerLowest,
              dark: scheme.surfaceContainerHighest,
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class McoimgCheckerboardPainter extends CustomPainter {
  const McoimgCheckerboardPainter({
    required this.light,
    required this.dark,
    this.cell = 8,
  });

  final Color light;
  final Color dark;
  final double cell;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = light);
    final paint = Paint()..color = dark;
    for (var y = 0; y * cell < size.height; y++) {
      for (var x = (y.isOdd ? 1 : 0); x * cell < size.width; x += 2) {
        canvas.drawRect(
          Rect.fromLTWH(
            x * cell,
            y * cell,
            math.min(cell, size.width - x * cell),
            math.min(cell, size.height - y * cell),
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant McoimgCheckerboardPainter oldDelegate) =>
      oldDelegate.light != light ||
      oldDelegate.dark != dark ||
      oldDelegate.cell != cell;
}
