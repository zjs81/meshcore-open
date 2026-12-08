import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import '../../services/mcoimg/mcoimg_optimizer.dart';

/// Converts a decoded picture to a [ui.Image] for drawing. The caller
/// disposes it.
Future<ui.Image> mcoimgUiImageFrom(img.Image source) async {
  final rgba =
      source.format == img.Format.uint8 &&
          source.numChannels == 4 &&
          !source.hasPalette
      ? source
      : source.convert(format: img.Format.uint8, numChannels: 4, alpha: 255);
  final buffer = await ui.ImmutableBuffer.fromUint8List(
    rgba.getBytes(order: img.ChannelOrder.rgba),
  );
  final descriptor = ui.ImageDescriptor.raw(
    buffer,
    width: rgba.width,
    height: rgba.height,
    pixelFormat: ui.PixelFormat.rgba8888,
  );
  final codec = await descriptor.instantiateCodec();
  final frame = await codec.getNextFrame();
  codec.dispose();
  descriptor.dispose();
  buffer.dispose();
  return frame.image;
}

/// The source picture with a draggable crop rectangle: drag inside to move
/// it, drag a corner to resize it. [aspect] (width / height) is kept while
/// resizing when given.
class McoimgCropView extends StatefulWidget {
  const McoimgCropView({
    super.key,
    required this.image,
    required this.crop,
    required this.onChanged,
    required this.semanticLabel,
    this.aspect,
    this.maxHeight = 320,
  });

  final ui.Image image;
  final McoimgCropRect crop;
  final double? aspect;
  final ValueChanged<McoimgCropRect> onChanged;
  final String semanticLabel;
  final double maxHeight;

  @override
  State<McoimgCropView> createState() => _McoimgCropViewState();
}

class _McoimgCropViewState extends State<McoimgCropView> {
  static const double _handleReach = 28;

  McoimgCropCorner? _corner;
  bool _moving = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final imageW = widget.image.width.toDouble();
    final imageH = widget.image.height.toDouble();
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math.min(
          constraints.maxWidth / imageW,
          widget.maxHeight / imageH,
        );
        final size = Size(imageW * scale, imageH * scale);
        Rect toView(McoimgCropRect c) => Rect.fromLTWH(
          c.x * scale,
          c.y * scale,
          c.width * scale,
          c.height * scale,
        );
        McoimgCropCorner? cornerAt(Offset p) {
          final rect = toView(widget.crop);
          final corners = <McoimgCropCorner, Offset>{
            McoimgCropCorner.topLeft: rect.topLeft,
            McoimgCropCorner.topRight: rect.topRight,
            McoimgCropCorner.bottomLeft: rect.bottomLeft,
            McoimgCropCorner.bottomRight: rect.bottomRight,
          };
          McoimgCropCorner? hit;
          var best = _handleReach;
          corners.forEach((corner, offset) {
            final d = (offset - p).distance;
            if (d <= best) {
              best = d;
              hit = corner;
            }
          });
          return hit;
        }

        bool grabs(Offset p) =>
            cornerAt(p) != null || toView(widget.crop).contains(p);

        return Center(
          child: Semantics(
            label: widget.semanticLabel,
            // A drag that starts on the crop box or a handle belongs to the
            // crop view at once, so a surrounding list does not scroll
            // instead; elsewhere on the picture the list scrolls as usual.
            child: RawGestureDetector(
              gestures: <Type, GestureRecognizerFactory>{
                _CropPanRecognizer:
                    GestureRecognizerFactoryWithHandlers<_CropPanRecognizer>(
                      () => _CropPanRecognizer(grabs: grabs),
                      (recognizer) => recognizer
                        ..grabs = grabs
                        ..onStart = (details) {
                          final p = details.localPosition;
                          _corner = cornerAt(p);
                          _moving =
                              _corner == null &&
                              toView(widget.crop).contains(p);
                        }
                        ..onUpdate = (details) {
                          final dx = details.delta.dx / scale;
                          final dy = details.delta.dy / scale;
                          final corner = _corner;
                          if (corner != null) {
                            widget.onChanged(
                              widget.crop.resized(
                                corner,
                                dx,
                                dy,
                                aspect: widget.aspect,
                                boundsWidth: imageW,
                                boundsHeight: imageH,
                                minSize: math.min(8, math.min(imageW, imageH)),
                              ),
                            );
                          } else if (_moving) {
                            widget.onChanged(
                              widget.crop.moved(dx, dy, imageW, imageH),
                            );
                          }
                        }
                        ..onEnd = (_) {
                          _corner = null;
                          _moving = false;
                        }
                        ..onCancel = () {
                          _corner = null;
                          _moving = false;
                        },
                    ),
              },
              child: SizedBox.fromSize(
                size: size,
                child: CustomPaint(
                  painter: _CropPainter(
                    image: widget.image,
                    crop: toView(widget.crop),
                    border: scheme.primary,
                    handle: scheme.onPrimary,
                    shade: scheme.scrim.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Pan recognizer that wins the arena as soon as the pointer lands on what
/// [grabs] accepts, instead of waiting for the drag slop (by which time a
/// vertical list would have claimed a vertical drag).
class _CropPanRecognizer extends PanGestureRecognizer {
  _CropPanRecognizer({required this.grabs});

  bool Function(Offset localPosition) grabs;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    if (grabs(event.localPosition)) {
      resolvePointer(event.pointer, GestureDisposition.accepted);
    }
  }
}

class _CropPainter extends CustomPainter {
  _CropPainter({
    required this.image,
    required this.crop,
    required this.border,
    required this.handle,
    required this.shade,
  });

  final ui.Image image;
  final Rect crop;
  final Color border;
  final Color handle;
  final Color shade;

  @override
  void paint(Canvas canvas, Size size) {
    final dst = Offset.zero & size;
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      dst,
      Paint()..filterQuality = FilterQuality.medium,
    );
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(dst)
      ..addRect(crop);
    canvas.drawPath(outside, Paint()..color = shade);
    canvas.drawRect(
      crop,
      Paint()
        ..color = border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    for (final corner in [
      crop.topLeft,
      crop.topRight,
      crop.bottomLeft,
      crop.bottomRight,
    ]) {
      canvas.drawCircle(corner, 9, Paint()..color = border);
      canvas.drawCircle(corner, 5, Paint()..color = handle);
    }
  }

  @override
  bool shouldRepaint(_CropPainter old) =>
      old.image != image ||
      old.crop != crop ||
      old.border != border ||
      old.handle != handle ||
      old.shade != shade;
}

/// The cropped part of the source picture, scaled to fit [maxSize].
class McoimgCroppedSourceView extends StatelessWidget {
  const McoimgCroppedSourceView({
    super.key,
    required this.image,
    required this.crop,
    required this.maxSize,
    this.smooth = true,
  });

  final ui.Image image;
  final McoimgCropRect crop;
  final double maxSize;
  final bool smooth;

  @override
  Widget build(BuildContext context) {
    final aspect = crop.aspect;
    final width = aspect >= 1 ? maxSize : maxSize * aspect;
    final height = aspect >= 1 ? maxSize / aspect : maxSize;
    return CustomPaint(
      size: Size(width, height),
      painter: _CroppedPainter(image: image, crop: crop, smooth: smooth),
    );
  }
}

class _CroppedPainter extends CustomPainter {
  _CroppedPainter({
    required this.image,
    required this.crop,
    required this.smooth,
  });

  final ui.Image image;
  final McoimgCropRect crop;
  final bool smooth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(crop.x, crop.y, crop.width, crop.height),
      Offset.zero & size,
      Paint()
        ..filterQuality = smooth ? FilterQuality.medium : FilterQuality.none,
    );
  }

  @override
  bool shouldRepaint(_CroppedPainter old) =>
      old.image != image || old.crop != crop || old.smooth != smooth;
}
