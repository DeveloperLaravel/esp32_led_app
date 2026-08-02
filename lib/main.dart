import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const Esp32App());
}

class Esp32App extends StatelessWidget {
  const Esp32App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESP32 Smart Lamps',
      locale: const Locale('ar'),
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xfff4f6fa),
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
    text: '192.168.43.150',
  );

  Timer? _statusTimer;

  bool _isConnected = false;
  bool _isLoading = false;

  bool _automaticMode = true;

  bool _lamp1 = false;
  bool _lamp2 = false;
  bool _lamp3 = false;

  double? _distance;

  String _message = 'أدخل عنوان ESP32 ثم اضغط اتصال';

  String get _baseUrl {
    String ip = _ipController.text.trim();

    while (ip.endsWith('/')) {
      ip = ip.substring(0, ip.length - 1);
    }

    if (ip.startsWith('http://') || ip.startsWith('https://')) {
      return ip;
    }

    return 'http://$ip';
  }

  @override
  void dispose() {
    _statusTimer?.cancel();
    _ipController.dispose();
    super.dispose();
  }

  Future<http.Response> _get(String path) async {
    final uri = Uri.parse('$_baseUrl$path');

    return http.get(uri).timeout(
          const Duration(seconds: 5),
        );
  }

  Future<void> _connect() async {
    if (_ipController.text.trim().isEmpty) {
      _showError('يرجى إدخال عنوان IP');
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
      _message = 'جاري الاتصال بـ ESP32...';
    });

    try {
      final response = await _get('/');

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _isConnected = true;
        _message = 'تم الاتصال بلوحة ESP32';
      });

      await _refreshStatus(showLoading: false);

      _startAutomaticRefresh();
    } on TimeoutException {
      _showError('انتهت مهلة الاتصال');
    } on SocketException {
      _showError(
        'تعذر الوصول إلى ESP32. تأكد أن الهاتف واللوحة على الشبكة نفسها.',
      );
    } catch (error) {
      _showError('فشل الاتصال: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _startAutomaticRefresh() {
    _statusTimer?.cancel();

    _statusTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (_isConnected && !_isLoading) {
          _refreshStatus(showLoading: false);
        }
      },
    );
  }

  Future<void> _refreshStatus({
    bool showLoading = true,
  }) async {
    if (showLoading) {
      setState(() {
        _isLoading = true;
        _message = 'جاري تحديث الحالة...';
      });
    }

    try {
      final response = await _get('/lamps/status');

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;

      final dynamic distanceValue = data['distance'];

      if (!mounted) return;

      setState(() {
        _automaticMode = data['mode'] == 'auto';

        _lamp1 = data['lamp1'] == true;
        _lamp2 = data['lamp2'] == true;
        _lamp3 = data['lamp3'] == true;

        if (distanceValue is num) {
          _distance = distanceValue.toDouble();
        } else {
          _distance = null;
        }

        _isConnected = true;
        _message = 'تم تحديث حالة النظام';
      });
    } on TimeoutException {
      if (showLoading) {
        _showError('انتهت مهلة قراءة الحالة');
      }
    } on SocketException {
      if (showLoading) {
        _showError('تعذر الاتصال بلوحة ESP32');
      }
    } on FormatException {
      if (showLoading) {
        _showError('استجابة ESP32 ليست JSON صحيحة');
      }
    } catch (error) {
      if (showLoading) {
        _showError('حدث خطأ: $error');
      }
    } finally {
      if (mounted && showLoading) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _changeMode(bool automatic) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _message = automatic
          ? 'جاري تفعيل الوضع التلقائي...'
          : 'جاري تفعيل الوضع اليدوي...';
    });

    try {
      final path = automatic ? '/mode/auto' : '/mode/manual';

      final response = await _get(path);

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
        _automaticMode = automatic;
        _message = automatic
            ? 'تم تفعيل التحكم بالحساس'
            : 'تم تفعيل التحكم من Flutter';
      });

      await _refreshStatus(showLoading: false);
    } on TimeoutException {
      _showError('انتهت مهلة تغيير الوضع');
    } on SocketException {
      _showError('تعذر الوصول إلى ESP32');
    } catch (error) {
      _showError('فشل تغيير الوضع: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _setLamp({
    required int lampNumber,
    required bool turnOn,
  }) async {
    if (_automaticMode) {
      _showError(
        'حوّل النظام إلى الوضع اليدوي أولًا',
      );
      return;
    }

    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _message = turnOn
          ? 'جاري تشغيل اللمبة $lampNumber...'
          : 'جاري إطفاء اللمبة $lampNumber...';
    });

    try {
      final action = turnOn ? 'on' : 'off';

      final response = await _get(
        '/lamp/$lampNumber/$action',
      );

      if (response.statusCode != 200) {
        throw HttpException(
          'رمز الاستجابة: ${response.statusCode}',
        );
      }

      if (!mounted) return;

      setState(() {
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
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _setAllLamps(bool turnOn) async {
    if (_automaticMode) {
      _showError(
        'حوّل النظام إلى الوضع اليدوي أولًا',
      );
      return;
    }

    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _message = turnOn
          ? 'جاري تشغيل جميع اللمبات...'
          : 'جاري إطفاء جميع اللمبات...';
    });

    try {
      final action = turnOn ? 'on' : 'off';

      final response = await _get(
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
          _isLoading = false;
        });
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;

    setState(() {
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

  String get _distanceText {
    if (_distance == null) {
      return 'لا توجد قراءة';
    }

    return '${_distance!.toStringAsFixed(1)} سم';
  }

  String get _distanceZone {
    final distance = _distance;

    if (distance == null) {
      return 'خارج النطاق';
    }

    if (distance >= 2 && distance <= 15) {
      return 'قريب: اللمبة الأولى';
    }

    if (distance > 15 && distance <= 35) {
      return 'متوسط: اللمبة الثانية';
    }

    if (distance > 35 && distance <= 60) {
      return 'بعيد: اللمبة الثالثة';
    }

    return 'بعيد جدًا: اللمبات مطفأة';
  }

  @override
  Widget build(BuildContext context) {
    final bool manualControlsEnabled =
        !_automaticMode && !_isLoading;

    final int activeLamps = [
      _lamp1,
      _lamp2,
      _lamp3,
    ].where((lamp) => lamp).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'نظام اللمبات الذكي',
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _isLoading
                ? null
                : () => _refreshStatus(),
            tooltip: 'تحديث',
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
                  _buildSystemStatusCard(
                    activeLamps: activeLamps,
                  ),
                  const SizedBox(height: 16),
                  _buildModeCard(),
                  const SizedBox(height: 16),
                  _buildDistanceCard(),
                  const SizedBox(height: 16),

                  _LampCard(
                    title: 'اللمبة الأولى',
                    subtitle: 'GPIO 33 • من 2 إلى 15 سم',
                    isOn: _lamp1,
                    enabled: manualControlsEnabled,
                    onChanged: (value) {
                      _setLamp(
                        lampNumber: 1,
                        turnOn: value,
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  _LampCard(
                    title: 'اللمبة الثانية',
                    subtitle: 'GPIO 13 • من 15 إلى 35 سم',
                    isOn: _lamp2,
                    enabled: manualControlsEnabled,
                    onChanged: (value) {
                      _setLamp(
                        lampNumber: 2,
                        turnOn: value,
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  _LampCard(
                    title: 'اللمبة الثالثة',
                    subtitle: 'GPIO 27 • من 35 إلى 60 سم',
                    isOn: _lamp3,
                    enabled: manualControlsEnabled,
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
                          onPressed: manualControlsEnabled
                              ? () => _setAllLamps(true)
                              : null,
                          icon: const Icon(Icons.lightbulb),
                          label: const Text('تشغيل الجميع'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: manualControlsEnabled
                              ? () => _setAllLamps(false)
                              : null,
                          icon: const Icon(
                            Icons.lightbulb_outline,
                          ),
                          label: const Text('إطفاء الجميع'),
                        ),
                      ),
                    ],
                  ),

                  if (_isLoading) ...[
                    const SizedBox(height: 20),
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
              textDirection: TextDirection.ltr,
              keyboardType: TextInputType.url,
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
                onPressed: _isLoading ? null : _connect,
                icon: const Icon(Icons.wifi_find),
                label: Text(
                  _isConnected
                      ? 'إعادة الاتصال'
                      : 'اتصال',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemStatusCard({
    required int activeLamps,
  }) {
    final statusColor =
        _isConnected ? Colors.green : Colors.red;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: statusColor.withValues(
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
              children: [
                Expanded(
                  child: _StatusItem(
                    label: 'الاتصال',
                    value: _isConnected
                        ? 'متصل'
                        : 'غير متصل',
                  ),
                ),
                Expanded(
                  child: _StatusItem(
                    label: 'الوضع',
                    value: _automaticMode
                        ? 'تلقائي'
                        : 'يدوي',
                  ),
                ),
                Expanded(
                  child: _StatusItem(
                    label: 'تعمل',
                    value: '$activeLamps / 3',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'وضع التشغيل',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment<bool>(
                  value: true,
                  icon: Icon(Icons.sensors),
                  label: Text('تلقائي'),
                ),
                ButtonSegment<bool>(
                  value: false,
                  icon: Icon(Icons.touch_app),
                  label: Text('يدوي'),
                ),
              ],
              selected: {_automaticMode},
              onSelectionChanged: _isLoading
                  ? null
                  : (values) {
                      _changeMode(values.first);
                    },
            ),
            const SizedBox(height: 10),
            Text(
              _automaticMode
                  ? 'الحساس يتحكم في اللمبات حسب المسافة.'
                  : 'يمكنك التحكم في كل لمبة من التطبيق.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDistanceCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withValues(
                  alpha: 0.12,
                ),
              ),
              child: const Icon(
                Icons.social_distance,
                size: 36,
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text('المسافة الحالية'),
                  const SizedBox(height: 4),
                  Text(
                    _distanceText,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(_distanceZone),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LampCard extends StatelessWidget {
  const _LampCard({
    required this.title,
    required this.subtitle,
    required this.isOn,
    required this.enabled,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool isOn;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn
                    ? Colors.amber.withValues(alpha: 0.2)
                    : Colors.grey.withValues(alpha: 0.12),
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
                  Text(subtitle),
                  const SizedBox(height: 4),
                  Text(
                    isOn ? 'تعمل الآن' : 'متوقفة',
                    style: TextStyle(
                      color: isOn
                          ? Colors.green
                          : Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: isOn,
              onChanged: enabled ? onChanged : null,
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
    return Column(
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
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}