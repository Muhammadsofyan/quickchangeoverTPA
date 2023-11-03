import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:get_it/get_it.dart';

part 'remote_config_state.dart';

class RemoteConfigCubit extends Cubit<RemoteConfigState> {
  RemoteConfigCubit() : super(const RemoteConfigState());

  Future<void> setRemoteConfig() async {
    int response = 0;
    try {
      await GetIt.I<FirebaseRemoteConfig>()
          .setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(minutes: 1),
      ));
      await GetIt.I<FirebaseRemoteConfig>().fetchAndActivate();

      response = GetIt.I<FirebaseRemoteConfig>().getInt("presponse");

      if (response == 200) {
        emit(state.copyWith(
            pStatus: RemoteConfigStatus.success, pInt: response));
      } else {
        emit(state.copyWith(pStatus: RemoteConfigStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(pStatus: RemoteConfigStatus.failed));
    }
    emit(state.copyWith());
  }
}
