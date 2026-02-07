import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_chat/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:wave_chat/router/app_pages.dart';
import 'package:wave_chat/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Wave Chat',
      theme: AppTheme.lightTheme,
        themeMode: ThemeMode.light,
        initialRoute: AppPages.initial,
        getPages: AppPages.routes,
        debugShowCheckedModeBanner: false,
    );
  }
}
