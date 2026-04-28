import 'dart:io';
import 'package:flutter/services.dart';
import 'package:screen_security/screen_security.dart';

class ScreenCaptureService {
  static const _channel = MethodChannel('screen_capture_channel');
  static final _screenSecurity = ScreenSecurity();

  static Future<void> disableCapture() async {
    if (Platform.isAndroid) {
      await _screenSecurity.enable();
    } else if (Platform.isIOS) {
      await _screenSecurity.enable();
      try {
        await _channel.invokeMethod('disableScreenCapture');
      } catch (_) {}
    }
  }

  static Future<void> enableCapture() async {
    if (Platform.isAndroid) {
      await _screenSecurity.disable();
    } else if (Platform.isIOS) {
      await _screenSecurity.disable();
      try {
        await _channel.invokeMethod('enableScreenCapture');
      } catch (_) {}
    }
  }
}
