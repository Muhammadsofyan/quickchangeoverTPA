import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/auth_repository.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit() : super(const LogoutState());

  final repo = AuthRepository();

  Future<void> logout() async {
    emit(state.copyWith(logoutStatus: LogoutStatus.loading));
    try {
      final response = await repo.logout();
      if (response.statusCode == 200) {
        emit(state.copyWith(logoutStatus: LogoutStatus.success));
      } else {
        emit(state.copyWith(logoutStatus: LogoutStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(logoutStatus: LogoutStatus.failed));
    }
  }
}
