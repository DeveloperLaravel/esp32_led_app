import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../bloc/esp32_bloc.dart';
import '../widgets/connection_status_card.dart';
import '../widgets/esp32_ip_field.dart';
import '../widgets/led_indicator.dart';

class Esp32ControlPage
    extends StatelessWidget {
  const Esp32ControlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<Esp32Bloc>(),
      child: const _Esp32ControlView(),
    );
  }
}

class _Esp32ControlView
    extends StatefulWidget {
  const _Esp32ControlView();

  @override
  State<_Esp32ControlView> createState() =>
      _Esp32ControlViewState();
}

class _Esp32ControlViewState
    extends State<_Esp32ControlView> {
  late final TextEditingController
      _ipController;

  @override
  void initState() {
    super.initState();

    final initialIp =
        context.read<Esp32Bloc>().state.ipAddress;

    _ipController = TextEditingController(
      text: initialIp,
    );
  }

  @override
  void dispose() {
    _ipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<Esp32Bloc, Esp32State>(
      listenWhen: (previous, current) {
        return previous.status != current.status &&
            current.status ==
                Esp32RequestStatus.failure;
      },
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(state.message),
              behavior:
                  SnackBarBehavior.floating,
            ),
          );
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'التحكم في لمبة ESP32',
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child:
              BlocBuilder<Esp32Bloc, Esp32State>(
            builder: (context, state) {
              final isLoading =
                  state.status ==
                  Esp32RequestStatus.loading;

              return Center(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(
                      maxWidth: 500,
                    ),
                    child: Card(
                      child: Padding(
                        padding:
                            const EdgeInsets.all(
                          24,
                        ),
                        child: Column(
                          children: [
                            LedIndicator(
                              isOn: state.isLedOn,
                            ),
                            const SizedBox(
                              height: 24,
                            ),
                            Esp32IpField(
                              controller:
                                  _ipController,
                              enabled: !isLoading,
                              onChanged: (value) {
                                context
                                    .read<
                                        Esp32Bloc>()
                                    .add(
                                      Esp32Event
                                          .ipChanged(
                                        value,
                                      ),
                                    );
                              },
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            ConnectionStatusCard(
                              isConnected:
                                  state.isConnected,
                              message:
                                  state.message,
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            SizedBox(
                              width:
                                  double.infinity,
                              child:
                                  OutlinedButton.icon(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        _hideKeyboard();

                                        context
                                            .read<
                                                Esp32Bloc>()
                                            .add(
                                              const Esp32Event
                                                  .connectionChecked(),
                                            );
                                      },
                                icon: const Icon(
                                  Icons.wifi_find,
                                ),
                                label: const Text(
                                  'فحص الاتصال',
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child:
                                      FilledButton.icon(
                                    onPressed:
                                        isLoading
                                            ? null
                                            : () {
                                                _hideKeyboard();

                                                context
                                                    .read<
                                                        Esp32Bloc>()
                                                    .add(
                                                      const Esp32Event
                                                          .ledTurnedOn(),
                                                    );
                                              },
                                    icon: const Icon(
                                      Icons
                                          .power_settings_new,
                                    ),
                                    label: const Text(
                                      'تشغيل',
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Expanded(
                                  child:
                                      FilledButton
                                          .tonalIcon(
                                    onPressed:
                                        isLoading
                                            ? null
                                            : () {
                                                _hideKeyboard();

                                                context
                                                    .read<
                                                        Esp32Bloc>()
                                                    .add(
                                                      const Esp32Event
                                                          .ledTurnedOff(),
                                                    );
                                              },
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
                            const SizedBox(
                              height: 12,
                            ),
                            SizedBox(
                              width:
                                  double.infinity,
                              child: TextButton.icon(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        _hideKeyboard();

                                        context
                                            .read<
                                                Esp32Bloc>()
                                            .add(
                                              const Esp32Event
                                                  .statusRequested(),
                                            );
                                      },
                                icon: const Icon(
                                  Icons.refresh,
                                ),
                                label: const Text(
                                  'تحديث حالة اللمبة',
                                ),
                              ),
                            ),
                            if (isLoading) ...[
                              const SizedBox(
                                height: 16,
                              ),
                              const LinearProgressIndicator(),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }
}