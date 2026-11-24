import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Closes a soft keyboard left open by a previous screen.
///
/// The iOS number pad has no dismiss key. A code field or the camera view can
/// leave it up over a screen that has no text field, and taps do nothing.
void dismissKeyboard() {
  FocusManager.instance.primaryFocus?.unfocus();
  SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
}
