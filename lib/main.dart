import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/UserPanel/splash.dart';
import 'package:miniproject/firebase_options.dart';

void main() async{
  Get.put(UIController(), permanent: true);
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  )
  );
}
