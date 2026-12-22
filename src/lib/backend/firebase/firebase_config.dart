import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCc64latiXOj0krnJXSJuU17cqCwHzOKPo",
            authDomain: "garage-link-m0hmmx.firebaseapp.com",
            projectId: "garage-link-m0hmmx",
            storageBucket: "garage-link-m0hmmx.firebasestorage.app",
            messagingSenderId: "532728842648",
            appId: "1:532728842648:web:a530a61cf47333cf9583ed",
            measurementId: "G-7F79T5JC4N"));
  } else {
    await Firebase.initializeApp();
  }
}
