import 'package:chat_app/Pages/Chat_page.dart';
import 'package:chat_app/Pages/login_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Pages/SingUp_page.dart';
import 'firebase_options.dart';
import 'firebase_options.dart' as cfg;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  debugPrint('APP_API_KEY = ${cfg.DefaultFirebaseOptions.currentPlatform.apiKey}');
  debugPrint('APP_PROJECT_ID = ${cfg.DefaultFirebaseOptions.currentPlatform.projectId}');
  runApp(chatApp());
}

class chatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: loging.id,
      routes: {
        loging.id:(_)=>loging(),
        singUp.id:(_)=>singUp(),
        chat_page.id:(_)=>chat_page(),
      },
    );
  }
}

