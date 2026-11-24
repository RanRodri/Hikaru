import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/mirror_garden/presentation/face_frame.dart';

void main() {
  const screen = Size(390, 844);

  test('the kept circle is the center of the picture the camera shows', () {
    final image = cameraPreviewImageRect(screen, 16 / 9);
    final circle = keptFaceCircle(image);

    expect(image.center.dx, closeTo(circle.center.dx, 0.01));
    expect(image.center.dy, closeTo(circle.center.dy, 0.01));
    expect(circle.width, closeTo(circle.height, 0.01));
    expect(circle.width, closeTo(image.shortestSide, 0.01));
    expect(circle.top, greaterThan(0));
    expect(circle.bottom, lessThan(screen.height));
  });

  test('the face oval sits inside the circle, with room for the label', () {
    final circle = keptFaceCircle(cameraPreviewImageRect(screen, 4 / 3));
    final oval = faceOvalRect(circle);

    expect(circle.contains(oval.center), isTrue);
    expect(oval.height, lessThan(circle.height));
    expect(oval.bottom, lessThan(circle.bottom - 24));
  });

  testWidgets('shows the framing instruction inside the guide', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 390,
            height: 844,
            child: FaceFrameGuide(
              cameraAspectRatio: 16 / 9,
              label: 'Centra tu rostro',
            ),
          ),
        ),
      ),
    );

    expect(find.text('Centra tu rostro'), findsOneWidget);
    expect(
      tester.getRect(find.text('Centra tu rostro')).bottom,
      lessThan(844 - 120),
    );
  });
}
