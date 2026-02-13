import 'package:final_project/views/home/Home_page.dart';
import 'package:final_project/core/resources/secrets.dart';
import 'package:final_project/firebase_options.dart';
import 'package:final_project/views/auth/login/login_page.dart';
import 'package:final_project/core/resources/theme_manager.dart';

import 'package:final_project/core/storage/shared_prefs_helper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefsHelper().init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await Supabase.initialize(url: Secrets.url, anonKey: Secrets.anonKey);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.getAppTheme(),
      home: SharedPrefsHelper().getString('userEmail') == null
          ? LoginView()
          : HomeView(),
    );
  }
}
