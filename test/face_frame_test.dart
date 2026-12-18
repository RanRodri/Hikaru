import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/mirror_garden/presentation/face_camera_screen.dart';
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

  test('cover scale covers landscape screens without excessive zoom', () {
    const landscapeScreen = Size(844, 390);
    final image = cameraPreviewImageRect(
      landscapeScreen,
      16 / 9,
      isLandscape: true,
    );

    expect(image.width, closeTo(landscapeScreen.width, 0.01));
    expect(image.height, greaterThanOrEqualTo(landscapeScreen.height));
    expect(image.width / image.height, closeTo(16 / 9, 0.01));
  });

  test('locks capture orientation only on iOS, not Android CameraX', () {
    expect(shouldLockCaptureOrientation(TargetPlatform.iOS, isWeb: false), isTrue);
    expect(
      shouldLockCaptureOrientation(TargetPlatform.android, isWeb: false),
      isFalse,
    );
    expect(shouldLockCaptureOrientation(TargetPlatform.iOS, isWeb: true), isFalse);
  });

  test('does not double-mirror front camera preview on mobile', () {
    expect(
      shouldMirrorFrontCameraPreview(
        lensDirection: CameraLensDirection.front,
        isWeb: false,
      ),
      isFalse,
    );
    expect(
      shouldMirrorFrontCameraPreview(
        lensDirection: CameraLensDirection.back,
        isWeb: false,
      ),
      isFalse,
    );
    expect(
      shouldMirrorFrontCameraPreview(
        lensDirection: CameraLensDirection.front,
        isWeb: true,
      ),
      isTrue,
    );
  });

  test('isCameraPreviewLandscape follows CameraPreview orientation priority', () {
    const baseValue = CameraValue(
      isInitialized: true,
      previewSize: Size(1280, 720),
      isRecordingVideo: false,
      isTakingPicture: false,
      isStreamingImages: false,
      isRecordingPaused: false,
      flashMode: FlashMode.off,
      exposureMode: ExposureMode.auto,
      focusMode: FocusMode.auto,
      exposurePointSupported: false,
      focusPointSupported: false,
      deviceOrientation: DeviceOrientation.portraitUp,
      description: CameraDescription(
        name: 'front',
        lensDirection: CameraLensDirection.front,
        sensorOrientation: 270,
      ),
    );

    expect(isCameraPreviewLandscape(baseValue), isFalse);
    expect(
      isCameraPreviewLandscape(
        baseValue.copyWith(deviceOrientation: DeviceOrientation.landscapeLeft),
      ),
      isTrue,
    );
    expect(
      isCameraPreviewLandscape(
        baseValue.copyWith(
          deviceOrientation: DeviceOrientation.landscapeLeft,
          lockedCaptureOrientation: Optional.of(DeviceOrientation.portraitUp),
        ),
      ),
      isFalse,
    );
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
