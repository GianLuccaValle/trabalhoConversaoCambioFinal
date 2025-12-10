import 'package:firebase_core/firebase_core.dart';

// INSTRUÇÕES:
// 1. Renomeie este arquivo para: firebase_config.dart
// 2. Substitua os valores abaixo pelas suas credenciais do Firebase
// 3. Você encontra essas informações em: Firebase Console > Project Settings > Your apps

class FirebaseConfig {
  static const FirebaseOptions options = FirebaseOptions(
    apiKey: "SUA_API_KEY_AQUI",
    authDomain: "seu-projeto.firebaseapp.com",
    projectId: "seu-projeto",
    storageBucket: "seu-projeto.firebasestorage.app",
    messagingSenderId: "SEU_MESSAGING_SENDER_ID",
    appId: "SEU_APP_ID",
  );
}