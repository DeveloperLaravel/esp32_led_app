import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/usecases/check_esp32_connection.dart';
import '../../domain/usecases/esp32_params.dart';
import '../../domain/usecases/get_led_status.dart';
import '../../domain/usecases/turn_led_off.dart';
import '../../domain/usecases/turn_led_on.dart';

part 'esp32_bloc.freezed.dart';
part 'esp32_event.dart';
part 'esp32_state.dart';

@injectable
class Esp32Bloc
    extends Bloc<Esp32Event, Esp32State> {
  Esp32Bloc(
    this._checkConnection,
    this._turnLedOn,
    this._turnLedOff,
    this._getLedStatus,
  ) : super(const Esp32State()) {
    on<Esp32IpChanged>(_onIpChanged);
    on<Esp32ConnectionChecked>(
      _onConnectionChecked,
    );
    on<Esp32LedTurnedOn>(_onLedTurnedOn);
    on<Esp32LedTurnedOff>(_onLedTurnedOff);
    on<Esp32StatusRequested>(
      _onStatusRequested,
    );
  }

  final CheckEsp32Connection _checkConnection;
  final TurnLedOn _turnLedOn;
  final TurnLedOff _turnLedOff;
  final GetLedStatus _getLedStatus;

  void _onIpChanged(
    Esp32IpChanged event,
    Emitter<Esp32State> emit,
  ) {
    emit(
      state.copyWith(
        ipAddress: event.ipAddress,
      ),
    );
  }

  Future<void> _onConnectionChecked(
    Esp32ConnectionChecked event,
    Emitter<Esp32State> emit,
  ) async {
    if (_isLoading) return;

    emit(
      state.copyWith(
        status: Esp32RequestStatus.loading,
        message: 'جاري الاتصال بـ ESP32...',
      ),
    );

    final result = await _checkConnection(
      Esp32Params(
        ipAddress: state.ipAddress,
      ),
    );

    switch (result) {
      case Success<void>():
        emit(
          state.copyWith(
            status: Esp32RequestStatus.success,
            isConnected: true,
            message:
                'تم الاتصال بلوحة ESP32 بنجاح',
          ),
        );

      case Error<void>():
        _emitFailure(
          emit,
          result.failure,
        );
    }
  }

  Future<void> _onLedTurnedOn(
    Esp32LedTurnedOn event,
    Emitter<Esp32State> emit,
  ) async {
    if (_isLoading) return;

    emit(
      state.copyWith(
        status: Esp32RequestStatus.loading,
        message: 'جاري تشغيل اللمبة...',
      ),
    );

    final result = await _turnLedOn(
      Esp32Params(
        ipAddress: state.ipAddress,
      ),
    );

    switch (result) {
      case Success<void>():
        emit(
          state.copyWith(
            status: Esp32RequestStatus.success,
            isConnected: true,
            isLedOn: true,
            message: 'تم تشغيل اللمبة',
          ),
        );

      case Error<void>():
        _emitFailure(
          emit,
          result.failure,
        );
    }
  }

  Future<void> _onLedTurnedOff(
    Esp32LedTurnedOff event,
    Emitter<Esp32State> emit,
  ) async {
    if (_isLoading) return;

    emit(
      state.copyWith(
        status: Esp32RequestStatus.loading,
        message: 'جاري إطفاء اللمبة...',
      ),
    );

    final result = await _turnLedOff(
      Esp32Params(
        ipAddress: state.ipAddress,
      ),
    );

    switch (result) {
      case Success<void>():
        emit(
          state.copyWith(
            status: Esp32RequestStatus.success,
            isConnected: true,
            isLedOn: false,
            message: 'تم إطفاء اللمبة',
          ),
        );

      case Error<void>():
        _emitFailure(
          emit,
          result.failure,
        );
    }
  }

  Future<void> _onStatusRequested(
    Esp32StatusRequested event,
    Emitter<Esp32State> emit,
  ) async {
    if (_isLoading) return;

    emit(
      state.copyWith(
        status: Esp32RequestStatus.loading,
        message:
            'جاري قراءة حالة اللمبة...',
      ),
    );

    final result = await _getLedStatus(
      Esp32Params(
        ipAddress: state.ipAddress,
      ),
    );

    switch (result) {
      case Success():
        final isOn = result.data.isOn;

        emit(
          state.copyWith(
            status: Esp32RequestStatus.success,
            isConnected: true,
            isLedOn: isOn,
            message: isOn
                ? 'اللمبة تعمل حاليًا'
                : 'اللمبة متوقفة حاليًا',
          ),
        );

      case Error():
        _emitFailure(
          emit,
          result.failure,
        );
    }
  }

  bool get _isLoading =>
      state.status ==
      Esp32RequestStatus.loading;

  void _emitFailure(
    Emitter<Esp32State> emit,
    Failure failure,
  ) {
    emit(
      state.copyWith(
        status: Esp32RequestStatus.failure,
        isConnected: false,
        message: _failureMessage(failure),
      ),
    );
  }

  String _failureMessage(Failure failure) {
    return failure.when(
      server: (message) => message,
      network: (message) => message,
      timeout: (message) => message,
      invalidResponse: (message) => message,
      validation: (message) => message,
      unknown: (message) => message,
    );
  }
}