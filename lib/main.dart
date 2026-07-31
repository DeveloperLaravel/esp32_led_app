import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const Esp32LedApp());
}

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
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: Esp32ControlPage(),
      ),
    );
  }
}

class Esp32ControlPage extends StatefulWidget {
  const Esp32ControlPage({super.key});

  @override
  State<Esp32ControlPage> createState() => _Esp32ControlPageState();
}

class _Esp32ControlPageState extends State<Esp32ControlPage> {
  final TextEditingController _ipController = TextEditingController(
    text: '10.162.170.123',
  );

  bool _isLedOn = false;
  bool _isLoading = false;
  bool _isConnected = false;

  String _message = 'أدخل عنوان ESP32 ثم اضغط فحص الاتصال';

  String get _baseUrl {
    final ip = _ipController.text.trim();

    if (ip.startsWith('http://') || ip.startsWith('https://')) {
      return ip;
    }

    return 'http://$ip';
  }

  @override
  void dispose() {
    _ipController.dispose();
    super.dispose();
  }

  Future<void> _checkConnection() async {
    await _sendRequest(
      path: '/',
      successMessage: 'تم الاتصال بلوحة ESP32 بنجاح',
      updateLedState: false,
    );
  }

  Future<void> _turnLedOn() async {
    await _sendRequest(
      path: '/led/on',
      successMessage: 'تم تشغيل اللمبة',
      newLedState: true,
    );
  }

  Future<void> _turnLedOff() async {
    await _sendRequest(
      path: '/led/off',
      successMessage: 'تم إطفاء اللمبة',
      newLedState: false,
    );
  }

  Future<void> _getLedStatus() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _message = 'جاري قراءة حالة اللمبة...';
    });

    try {
      final uri = Uri.parse('$_baseUrl/led/status');

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 5));

      if (response.statusCode != 200) {
        throw HttpException(
          'خطأ من ESP32: ${response.statusCode}',
        );
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final ledValue = data['led']?.toString().toLowerCase();

      if (!mounted) return;

      setState(() {
        _isLedOn = ledValue == 'on';
        _isConnected = true;
        _message = _isLedOn
            ? 'اللمبة تعمل حاليًا'
            : 'اللمبة متوقفة حاليًا';
      });
    } on TimeoutException {
      _showError(
        'انتهت مهلة الاتصال. تأكد من عنوان IP والشبكة.',
      );
    } on SocketException {
      _showError(
        'تعذر الوصول إلى ESP32. تأكد أن الهاتف واللوحة على الشبكة نفسها.',
      );
    } on FormatException {
      _showError('استجابة ESP32 ليست بصيغة JSON صحيحة.');
    } catch (error) {
      _showError('حدث خطأ: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _sendRequest({
    required String path,
    required String successMessage,
    bool? newLedState,
    bool updateLedState = true,
  }) async {
    if (_isLoading) return;

    FocusScope.of(context).unfocus();

    if (_ipController.text.trim().isEmpty) {
      _showError('يرجى إدخال عنوان IP الخاص بلوحة ESP32.');
      return;
    }

    setState(() {
      _isLoading = true;
      _message = 'جاري الاتصال بـ ESP32...';
    });

    try {
      final uri = Uri.parse('$_baseUrl$path');

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 5));

      if (response.statusCode < 200 ||
          response.statusCode >= 300) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _isConnected = true;
        _message = successMessage;

        if (updateLedState && newLedState != null) {
          _isLedOn = newLedState;
        }
      });
    } on TimeoutException {
      _showError(
        'انتهت مهلة الاتصال. تأكد من عنوان IP.',
      );
    } on SocketException {
      _showError(
        'تعذر الوصول إلى ESP32. تحقق من الشبكة وعنوان IP.',
      );
    } catch (error) {
      _showError('فشل تنفيذ الأمر: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;

    setState(() {
      _isConnected = false;
      _message = message;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _isConnected
        ? Colors.green
        : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: const Text('التحكم في لمبة ESP32'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(
                          milliseconds: 300,
                        ),
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isLedOn
                              ? Colors.amber
                              : Colors.grey.shade300,
                          boxShadow: _isLedOn
                              ? [
                                  BoxShadow(
                                    color: Colors.amber.withValues(
                                      alpha: 0.5,
                                    ),
                                    blurRadius: 35,
                                    spreadRadius: 10,
                                  ),
                                ]
                              : null,
                        ),
                        child: Icon(
                          _isLedOn
                              ? Icons.lightbulb
                              : Icons.lightbulb_outline,
                          size: 75,
                          color: _isLedOn
                              ? Colors.white
                              : Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        _isLedOn
                            ? 'اللمبة تعمل'
                            : 'اللمبة متوقفة',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 24),

                      TextField(
                        controller: _ipController,
                        keyboardType:
                            TextInputType.url,
                        textDirection:
                            TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText:
                              'عنوان IP الخاص بـ ESP32',
                          hintText: '192.168.1.105',
                          prefixIcon:
                              Icon(Icons.router),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(
                            alpha: 0.1,
                          ),
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _isConnected
                                  ? Icons.wifi
                                  : Icons.wifi_off,
                              color: statusColor,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(_message),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _isLoading
                              ? null
                              : _checkConnection,
                          icon: const Icon(
                            Icons.wifi_find,
                          ),
                          label: const Text(
                            'فحص الاتصال',
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _isLoading
                                  ? null
                                  : _turnLedOn,
                              icon: const Icon(
                                Icons.power_settings_new,
                              ),
                              label: const Text(
                                'تشغيل',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child:
                                FilledButton.tonalIcon(
                              onPressed: _isLoading
                                  ? null
                                  : _turnLedOff,
                              icon: const Icon(
                                Icons.power_off,
                              ),
                              label: const Text(
                                'إطفاء',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: TextButton.icon(
                          onPressed: _isLoading
                              ? null
                              : _getLedStatus,
                          icon: const Icon(
                            Icons.refresh,
                          ),
                          label: const Text(
                            'تحديث حالة اللمبة',
                          ),
                        ),
                      ),

                      if (_isLoading) ...[
                        const SizedBox(height: 16),
                        const LinearProgressIndicator(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}