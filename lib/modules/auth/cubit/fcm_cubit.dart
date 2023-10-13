import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/auth_repository.dart';

part 'fcm_state.dart';

class FcmCubit extends Cubit<FcmState> {
  FcmCubit() : super(const FcmState());

  final repo = AuthRepository();

  Future<void> setFcm(String uuid) async {
    final baseResponse = await repo.setFCM(uuid);

    if (baseResponse.statusCode == 200) {
      emit(state.copyWith(fcmStatus: FcmStatus.success));
    } else {
      emit(state.copyWith(fcmStatus: FcmStatus.failed));
    }
    emit(state.copyWith());
  }
}
