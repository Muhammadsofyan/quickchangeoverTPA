import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:quick_change_over/models/user.dart';

import '../../../utils/constant.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(const UserState());

  Future<void> checkUser() async {
    emit(state.copyWith(userStatus: UserStatus.loading));
    final box = await Hive.openLazyBox(boxUser);

    final token = await box.get(kToken);
    final user = await box.get(kUserData);

    if (token != null) {
      emit(state.copyWith(userStatus: UserStatus.success, user: user as User));
    } else {
      emit(state.copyWith(userStatus: UserStatus.failed));
    }
  }
}
