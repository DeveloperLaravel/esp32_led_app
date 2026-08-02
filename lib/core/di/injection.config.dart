// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/esp32_led/data/datasources/esp32_remote_data_source.dart'
    as _i448;
import '../../features/esp32_led/data/datasources/esp32_remote_data_source_impl.dart'
    as _i223;
import '../../features/esp32_led/data/repositories/esp32_repository_impl.dart'
    as _i976;
import '../../features/esp32_led/domain/repositories/esp32_repository.dart'
    as _i697;
import '../../features/esp32_led/domain/usecases/check_esp32_connection.dart'
    as _i605;
import '../../features/esp32_led/domain/usecases/get_led_status.dart' as _i252;
import '../../features/esp32_led/domain/usecases/turn_led_off.dart' as _i508;
import '../../features/esp32_led/domain/usecases/turn_led_on.dart' as _i94;
import '../../features/esp32_led/presentaion/bloc/esp32_bloc.dart' as _i640;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i448.Esp32RemoteDataSource>(
      () => _i223.Esp32RemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i697.Esp32Repository>(
      () => _i976.Esp32RepositoryImpl(gh<_i448.Esp32RemoteDataSource>()),
    );
    gh.factory<_i605.CheckEsp32Connection>(
      () => _i605.CheckEsp32Connection(gh<_i697.Esp32Repository>()),
    );
    gh.factory<_i252.GetLedStatus>(
      () => _i252.GetLedStatus(gh<_i697.Esp32Repository>()),
    );
    gh.factory<_i508.TurnLedOff>(
      () => _i508.TurnLedOff(gh<_i697.Esp32Repository>()),
    );
    gh.factory<_i94.TurnLedOn>(
      () => _i94.TurnLedOn(gh<_i697.Esp32Repository>()),
    );
    gh.factory<_i640.Esp32Bloc>(
      () => _i640.Esp32Bloc(
        gh<_i605.CheckEsp32Connection>(),
        gh<_i94.TurnLedOn>(),
        gh<_i508.TurnLedOff>(),
        gh<_i252.GetLedStatus>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
