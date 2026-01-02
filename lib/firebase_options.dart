// Firebase configuration for huetravelapp project
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return web; // Use web config for Windows
      case TargetPlatform.linux:
        return web; // Use web config for Linux
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDkh3Qf-yaZmuKqE8gkOpimYIWfz3fRqlg',
    appId: '1:999765980466:web:4e8b5c4f920bb7b29a932b',
    messagingSenderId: '999765980466',
    projectId: 'huetravelapp',
    authDomain: 'huetravelapp.firebaseapp.com',
    storageBucket: 'huetravelapp.firebasestorage.app',
    measurementId: 'G-8H2J675290',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDlKhOUyT9O-6sNJkS6-bW_mrH5ESKGc9U',
    appId: '1:999765980466:android:b4395435562b882e9a932b',
    messagingSenderId: '999765980466',
    projectId: 'huetravelapp',
    storageBucket: 'huetravelapp.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDkh3Qf-yaZmuKqE8gkOpimYIWfz3fRqlg',
    appId: '1:999765980466:web:4e8b5c4f920bb7b29a932b',
    messagingSenderId: '999765980466',
    projectId: 'huetravelapp',
    storageBucket: 'huetravelapp.firebasestorage.app',
    iosBundleId: 'com.example.hueTravelApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDkh3Qf-yaZmuKqE8gkOpimYIWfz3fRqlg',
    appId: '1:999765980466:web:4e8b5c4f920bb7b29a932b',
    messagingSenderId: '999765980466',
    projectId: 'huetravelapp',
    storageBucket: 'huetravelapp.firebasestorage.app',
    iosBundleId: 'com.example.hueTravelApp',
  );
}
