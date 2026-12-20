import 'dart:io' show Platform;
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform =>
      Platform.isIOS ? ios : android;

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAcmlP9cEx23Spiho1EPdSAOeAHpy2Yh50',
    appId: '1:427624009604:android:0b478ded5d1c444ee197d1',
    messagingSenderId: '427624009604',
    projectId: 'smartstorage-31a9d',
    storageBucket: 'smartstorage-31a9d.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBDVp4McjiEGMRl5kCCWQ1yX6GISE-GjkI',
    appId: '1:427624009604:ios:b25747b23663bdf7e197d1',
    messagingSenderId: '427624009604',
    projectId: 'smartstorage-31a9d',
    storageBucket: 'smartstorage-31a9d.firebasestorage.app',
    iosBundleId: 'com.example.smartStorage',
  );
}
