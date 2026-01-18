import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/root/internacionalization.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: const Locale('bn'),
      fallbackLocale: const Locale('en'),
      title: 'GetX i18n',
      home: const HomePage(),
    );
  }
}

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'app_title': 'GetX Localization Demo',
      'hello': 'Hello',
      'change_language': 'Change Language',
    },
    'bn_BD': {
      'app_title': 'গেটএক্স লোকালাইজেশন ডেমো',
      'hello': 'হ্যালো',
      'change_language': 'ভাষা পরিবর্তন করুন',
    },
  };
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void changeLanguage(Locale locale) {
    Get.updateLocale(locale);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('app_title'.tr)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('hello'.tr, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => changeLanguage(const Locale('en')),
              child: const Text('English'),
            ),
            ElevatedButton(
              onPressed: () => changeLanguage(const Locale('bn')),
              child: const Text('বাংলা'),
            ),
          ],
        ),
      ),
    );
  }
}
