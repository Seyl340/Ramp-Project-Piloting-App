import 'dart:io' show Platform;

void someFunction() {
  if (Platform.isAndroid) {
    // Android-specific code
    print("Running on Android");
  } else if (Platform.isIOS) {
    // iOS-specific code
    print("Running on iOS");
  } else {
    // Web or other platform code
    print("Running on another platform");
  }
}