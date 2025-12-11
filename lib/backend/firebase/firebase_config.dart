import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAsJa3EZRw4EQJnfxjEfIOxTvo8ck2fbiA",
            authDomain: "elektra-automotriz-proyecto.firebaseapp.com",
            projectId: "elektra-automotriz-proyecto",
            storageBucket: "elektra-automotriz-proyecto.firebasestorage.app",
            messagingSenderId: "1094687999023",
            appId: "1:1094687999023:web:827bb8641680510d3832da",
            measurementId: "G-8Q7PK1ZDS3"));
  } else {
    await Firebase.initializeApp();
  }
}
