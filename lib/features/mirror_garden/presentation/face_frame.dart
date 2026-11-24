import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/design_system/tokens/app_colors.dart';
import '../../../core/design_system/tokens/app_font_sizes.dart';
import '../../../core/design_system/tokens/app_typography.dart';

/// Where the full camera image is painted when the preview covers [screen].
///
/// [cameraAspectRatio] is `previewSize.width / previewSize.height`. The
/// preview widget is shown in portrait, then scaled from the center until it
/// covers the screen. The same rect is the framing guide, so the oval sits on
/// the picture the person actually sees.
Rect cameraPreviewImageRect(Size screen, double cameraAspectRatio) {
  final layout = _previewLayoutSize(screen, cameraAspectRatio);
  final scale = cameraPreviewCoverScale(screen, cameraAspectRatio);
  return Rect.fromCenter(
    center: screen.center(Offset.zero),
    width: layout.width * scale,
    height: layout.height * scale,
  );
}

/// Scale applied to the portrait preview so it covers [screen].
double cameraPreviewCoverScale(Size screen, double cameraAspectRatio) {
  final layout = _previewLayoutSize(screen, cameraAspectRatio);
  if (layout.width == 0) return 1;
  var scale = screen.width / screen.height * cameraAspectRatio;
  if (scale < 1) scale = 1 / scale;
  return scale;
}

Size _previewLayoutSize(Size screen, double cameraAspectRatio) {
  final widgetAspect = 1 / cameraAspectRatio;
  var layoutWidth = screen.width;
  var layoutHeight = layoutWidth / widgetAspect;
  if (layoutHeight > screen.height) {
    layoutHeight = screen.height;
    layoutWidth = layoutHeight * widgetAspect;
  }
  return Size(layoutWidth, layoutHeight);
}

/// Center square that a circular [BoxFit.cover] keeps from [image].
Rect keptFaceCircle(Rect image) {
  final side = math.min(image.width, image.height);
  return Rect.fromCenter(center: image.center, width: side, height: side);
}

/// Face oval inside [crop], clear of the chin so the label fits under it.
Rect faceOvalRect(Rect crop) {
  return Rect.fromCenter(
    center: crop.center.translate(0, -crop.height * 0.05),
    width: crop.width * 0.64,
    height: crop.height * 0.76,
  );
}

/// Dims everything outside the kept circle and draws the face oval.
class FaceFrameGuide extends StatelessWidget {
  const FaceFrameGuide({
    super.key,
    required this.cameraAspectRatio,
    required this.label,
  });

  final double cameraAspectRatio;
  final String label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screen = Size(constraints.maxWidth, constraints.maxHeight);
        final crop = keptFaceCircle(
          cameraPreviewImageRect(screen, cameraAspectRatio),
        );
        final oval = faceOvalRect(crop);
        return Semantics(
          label: label,
          child: Stack(
            children: [
              Positioned.fill(
                child: ExcludeSemantics(
                  child: CustomPaint(
                    painter: _FaceGuidePainter(crop: crop, oval: oval),
                  ),
                ),
              ),
              Positioned(
                left: crop.left + 12,
                width: math.max(0, crop.width - 24),
                top: oval.bottom + 8,
                child: ExcludeSemantics(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: AppTypography.subheadline.copyWith(
                      color: AppColors.white,
                      fontSize: AppFontSizes.s14,
                      height: 1.2,
                      shadows: const [
                        Shadow(color: Color(0xB3000000), blurRadius: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FaceGuidePainter extends CustomPainter {
  const _FaceGuidePainter({required this.crop, required this.oval});

  final Rect crop;
  final Rect oval;

  @override
  void paint(Canvas canvas, Size size) {
    final dim = Path()
      ..addRect(Offset.zero & size)
      ..addOval(crop)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(
      dim,
      Paint()..color = AppColors.dark.withValues(alpha: 0.5),
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = AppColors.champagneGold.withValues(alpha: 0.92);
    canvas.drawOval(crop, stroke);
    canvas.drawOval(oval, stroke);
  }

  @override
  bool shouldRepaint(_FaceGuidePainter oldDelegate) =>
      oldDelegate.crop != crop || oldDelegate.oval != oval;
}
