import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const Esp32LampsApp());
}

class Esp32LampsApp extends StatelessWidget {
  const Esp32LampsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'التحكم في اللمبات',
      locale: const Locale('ar'),
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: LampsControlPage(),
      ),
    );
  }
}

class LampsControlPage extends StatefulWidget {
  const LampsControlPage({super.key});

  @override
  State<LampsControlPage> createState() =>
      _LampsControlPageState();
}

class _LampsControlPageState
    extends State<LampsControlPage> {
  final TextEditingController _ipController =
      TextEditingController(
    text: '10.162.170.123',
  );

  bool _lamp1 = false;
  bool _lamp2 = false;
  bool _lamp3 = false;

  bool _isConnected = false;
  bool _isCheckingConnection = false;
  bool _isAllLoading = false;

  int? _loadingLamp;

  String _message =
      'أدخل عنوان ESP32 ثم اضغط فحص الاتصال';

  String get _baseUrl {
    String value = _ipController.text.trim();

    while (value.endsWith('/')) {
      value = value.substring(0, value.length - 1);
    }

    if (value.startsWith('http://') ||
        value.startsWith('https://')) {
      return value;
    }

    return 'http://$value';
  }

  @override
  void dispose() {
    _ipController.dispose();
    super.dispose();
  }

  Future<http.Response> _getRequest(
    String path,
  ) async {
    final uri = Uri.parse('$_baseUrl$path');

    return http
        .get(uri)
        .timeout(const Duration(seconds: 6));
  }

  Future<void> _checkConnection() async {
    if (_ipController.text.trim().isEmpty) {
      _showError('أدخل عنوان IP الخاص بـ ESP32');
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isCheckingConnection = true;
      _message = 'جاري فحص الاتصال...';
    });

    try {
      final response = await _getRequest('/');

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _isConnected = true;
        _message = 'تم الاتصال بلوحة ESP32 بنجاح';
      });

      await _refreshStatus(showLoading: false);
    } on TimeoutException {
      _showError(
        'انتهت مهلة الاتصال. تحقق من عنوان IP.',
      );
    } on SocketException {
      _showError(
        'تعذر الوصول إلى ESP32. تأكد أن الهاتف واللوحة على الشبكة نفسها.',
      );
    } catch (error) {
      _showError('فشل الاتصال: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isCheckingConnection = false;
        });
      }
    }
  }

  Future<void> _setLamp({
    required int lampNumber,
    required bool turnOn,
  }) async {
    if (_loadingLamp != null || _isAllLoading) {
      return;
    }

    setState(() {
      _loadingLamp = lampNumber;
      _message = turnOn
          ? 'جاري تشغيل اللمبة $lampNumber...'
          : 'جاري إطفاء اللمبة $lampNumber...';
    });

    try {
      final action = turnOn ? 'on' : 'off';

      final response = await _getRequest(
        '/lamp/$lampNumber/$action',
      );

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _isConnected = true;

        switch (lampNumber) {
          case 1:
            _lamp1 = turnOn;
            break;

          case 2:
            _lamp2 = turnOn;
            break;

          case 3:
            _lamp3 = turnOn;
            break;
        }

        _message = turnOn
            ? 'تم تشغيل اللمبة $lampNumber'
            : 'تم إطفاء اللمبة $lampNumber';
      });
    } on TimeoutException {
      _showError('انتهت مهلة تنفيذ الأمر');
    } on SocketException {
      _showError('تعذر الوصول إلى ESP32');
    } catch (error) {
      _showError('فشل تنفيذ الأمر: $error');
    } finally {
      if (mounted) {
        setState(() {
          _loadingLamp = null;
        });
      }
    }
  }

  Future<void> _setAllLamps(bool turnOn) async {
    if (_isAllLoading || _loadingLamp != null) {
      return;
    }

    setState(() {
      _isAllLoading = true;
      _message = turnOn
          ? 'جاري تشغيل جميع اللمبات...'
          : 'جاري إطفاء جميع اللمبات...';
    });

    try {
      final action = turnOn ? 'on' : 'off';

      final response = await _getRequest(
        '/lamps/$action',
      );

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _lamp1 = turnOn;
        _lamp2 = turnOn;
        _lamp3 = turnOn;
        _isConnected = true;

        _message = turnOn
            ? 'تم تشغيل جميع اللمبات'
            : 'تم إطفاء جميع اللمبات';
      });
    } on TimeoutException {
      _showError('انتهت مهلة تنفيذ الأمر');
    } on SocketException {
      _showError('تعذر الوصول إلى ESP32');
    } catch (error) {
      _showError('فشل تنفيذ الأمر: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isAllLoading = false;
        });
      }
    }
  }

  Future<void> _refreshStatus({
    bool showLoading = true,
  }) async {
    if (showLoading) {
      setState(() {
        _isAllLoading = true;
        _message = 'جاري تحديث حالة اللمبات...';
      });
    }

    try {
      final response = await _getRequest(
        '/lamps/status',
      );

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      final Map<String, dynamic> data =
          jsonDecode(response.body);

      if (!mounted) return;

      setState(() {
        _lamp1 = data['lamp1'] == true;
        _lamp2 = data['lamp2'] == true;
        _lamp3 = data['lamp3'] == true;

        _isConnected = true;
        _message = 'تم تحديث حالة اللمبات';
      });
    } on TimeoutException {
      _showError('انتهت مهلة قراءة الحالة');
    } on SocketException {
      _showError('تعذر الوصول إلى ESP32');
    } on FormatException {
      _showError('استجابة ESP32 غير صحيحة');
    } catch (error) {
      _showError('فشل قراءة الحالة: $error');
    } finally {
      if (mounted && showLoading) {
        setState(() {
          _isAllLoading = false;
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
    final bool allOn =
        _lamp1 && _lamp2 && _lamp3;

    final bool anyOn =
        _lamp1 || _lamp2 || _lamp3;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'التحكم في ثلاث لمبات',
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _isAllLoading
                ? null
                : () => _refreshStatus(),
            tooltip: 'تحديث الحالة',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 650,
              ),
              child: Column(
                children: [
                  _buildConnectionCard(),
                  const SizedBox(height: 16),

                  _buildSummaryCard(
                    allOn: allOn,
                    anyOn: anyOn,
                  ),
                  const SizedBox(height: 16),

                  _LampCard(
                    number: 1,
                    title: 'اللمبة الأولى',
                    gpio: 33,
                    isOn: _lamp1,
                    isLoading: _loadingLamp == 1,
                    onChanged: (value) {
                      _setLamp(
                        lampNumber: 1,
                        turnOn: value,
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  _LampCard(
                    number: 2,
                    title: 'اللمبة الثانية',
                    gpio: 13,
                    isOn: _lamp2,
                    isLoading: _loadingLamp == 2,
                    onChanged: (value) {
                      _setLamp(
                        lampNumber: 2,
                        turnOn: value,
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  _LampCard(
                    number: 3,
                    title: 'اللمبة الثالثة',
                    gpio: 27,
                    isOn: _lamp3,
                    isLoading: _loadingLamp == 3,
                    onChanged: (value) {
                      _setLamp(
                        lampNumber: 3,
                        turnOn: value,
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _isAllLoading
                              ? null
                              : () => _setAllLamps(
                                    true,
                                  ),
                          icon: const Icon(
                            Icons.lightbulb,
                          ),
                          label: const Text(
                            'تشغيل الجميع',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child:
                            FilledButton.tonalIcon(
                          onPressed: _isAllLoading
                              ? null
                              : () => _setAllLamps(
                                    false,
                                  ),
                          icon: const Icon(
                            Icons.lightbulb_outline,
                          ),
                          label: const Text(
                            'إطفاء الجميع',
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (_isAllLoading) ...[
                    const SizedBox(height: 16),
                    const LinearProgressIndicator(),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConnectionCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _ipController,
              keyboardType: TextInputType.url,
              textDirection: TextDirection.ltr,
              decoration: const InputDecoration(
                labelText: 'عنوان IP الخاص بـ ESP32',
                hintText: '192.168.43.150',
                prefixIcon: Icon(Icons.router),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isCheckingConnection
                    ? null
                    : _checkConnection,
                icon: _isCheckingConnection
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        Icons.wifi_find,
                      ),
                label: Text(
                  _isCheckingConnection
                      ? 'جاري الاتصال...'
                      : 'فحص الاتصال',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required bool allOn,
    required bool anyOn,
  }) {
    final Color statusColor =
        _isConnected ? Colors.green : Colors.red;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor:
                      statusColor.withValues(
                    alpha: 0.12,
                  ),
                  child: Icon(
                    _isConnected
                        ? Icons.wifi
                        : Icons.wifi_off,
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _message,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 28),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [
                _StatusItem(
                  label: 'المتصلة',
                  value: _isConnected
                      ? 'نعم'
                      : 'لا',
                ),
                _StatusItem(
                  label: 'اللمبات العاملة',
                  value:
                      '${[_lamp1, _lamp2, _lamp3].where((lamp) => lamp).length}/3',
                ),
                _StatusItem(
                  label: 'الحالة العامة',
                  value: allOn
                      ? 'الكل يعمل'
                      : anyOn
                          ? 'جزئي'
                          : 'الكل متوقف',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LampCard extends StatelessWidget {
  const _LampCard({
    required this.number,
    required this.title,
    required this.gpio,
    required this.isOn,
    required this.isLoading,
    required this.onChanged,
  });

  final int number;
  final String title;
  final int gpio;
  final bool isOn;
  final bool isLoading;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            AnimatedContainer(
              duration:
                  const Duration(milliseconds: 250),
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn
                    ? Colors.amber.withValues(
                        alpha: 0.18,
                      )
                    : Colors.grey.withValues(
                        alpha: 0.14,
                      ),
              ),
              child: Icon(
                isOn
                    ? Icons.lightbulb
                    : Icons.lightbulb_outline,
                color: isOn
                    ? Colors.amber.shade800
                    : Colors.grey,
                size: 32,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'GPIO $gpio • ${isOn ? "تعمل" : "متوقفة"}',
                    style: TextStyle(
                      color: isOn
                          ? Colors.green
                          : Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            if (isLoading)
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                ),
              )
            else
              Switch(
                value: isOn,
                onChanged: onChanged,
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  const _StatusItem({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall,
          ),
        ],
      ),
    );
  }
}