
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.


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
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBYEfjHsBUj5Xl8tEe9rqQfHiJYilrqq-w',
    appId: '1:1044725609500:web:21bafba5a1d4058aa99bd9',
    messagingSenderId: '1044725609500',
    projectId: 'charityminiapp-9e10c',
    authDomain: 'charityminiapp-9e10c.firebaseapp.com',
    storageBucket: 'charityminiapp-9e10c.firebasestorage.app',
    measurementId: 'G-PMR0BZZ9YQ',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCwbdQQsh5z7VjMrEajfEnJaQE_FmwNCXo',
    appId: '1:1044725609500:android:f995d03bee970ceca99bd9',
    messagingSenderId: '1044725609500',
    projectId: 'charityminiapp-9e10c',
    storageBucket: 'charityminiapp-9e10c.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCKISQLRCrPf8Nei08nAYT6ahYyRK5EkEU',
    appId: '1:1044725609500:ios:4987fb3a7996cb57a99bd9',
    messagingSenderId: '1044725609500',
    projectId: 'charityminiapp-9e10c',
    storageBucket: 'charityminiapp-9e10c.firebasestorage.app',
    iosClientId: '1044725609500-hrhq7aqfcjd77vjeos7g1r0t88199pkp.apps.googleusercontent.com',
    iosBundleId: 'com.example.charityminiapp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCKISQLRCrPf8Nei08nAYT6ahYyRK5EkEU',
    appId: '1:1044725609500:ios:4987fb3a7996cb57a99bd9',
    messagingSenderId: '1044725609500',
    projectId: 'charityminiapp-9e10c',
    storageBucket: 'charityminiapp-9e10c.firebasestorage.app',
    iosClientId: '1044725609500-hrhq7aqfcjd77vjeos7g1r0t88199pkp.apps.googleusercontent.com',
    iosBundleId: 'com.example.charityminiapp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBYEfjHsBUj5Xl8tEe9rqQfHiJYilrqq-w',
    appId: '1:1044725609500:web:8cbffbdfcbcee511a99bd9',
    messagingSenderId: '1044725609500',
    projectId: 'charityminiapp-9e10c',
    authDomain: 'charityminiapp-9e10c.firebaseapp.com',
    storageBucket: 'charityminiapp-9e10c.firebasestorage.app',
    measurementId: 'G-P29MLCD64N',
  );
}
