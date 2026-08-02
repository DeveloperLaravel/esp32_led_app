import 'package:flutter/material.dart';

import 'features/esp32_led/presentaion/page/esp32_control_page.dart';


class Esp32LedApp extends StatelessWidget {
  const Esp32LedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'التحكم في ESP32',
      locale: const Locale('ar'),
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        inputDecorationTheme:
            const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: Esp32ControlPage(),
      ),
    );
  }
}