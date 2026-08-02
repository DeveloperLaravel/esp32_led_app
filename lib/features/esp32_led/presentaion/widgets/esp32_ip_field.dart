import 'package:flutter/material.dart';

class Esp32IpField extends StatelessWidget {
  const Esp32IpField({
    required this.controller,
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      onChanged: onChanged,
      keyboardType: TextInputType.url,
      textDirection: TextDirection.ltr,
      decoration: const InputDecoration(
        labelText: 'عنوان IP الخاص بـ ESP32',
        hintText: '192.168.1.105',
        prefixIcon: Icon(Icons.router),
        border: OutlineInputBorder(),
      ),
    );
  }
}