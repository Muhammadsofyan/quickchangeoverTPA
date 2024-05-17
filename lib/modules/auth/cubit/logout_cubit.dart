import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/auth_repository.dart';
import 'dart:convert';
import '../../eshopfloor/eshopfloor_screen.dart';
import 'package:http/http.dart' as http; // Import http library

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit() : super(const LogoutState());

  final repo = AuthRepository();

  Future<void> logout(String? email) async {
    emit(state.copyWith(logoutStatus: LogoutStatus.loading));
    try {
      // final instanceUrl = context.watch<InstanceUrlBloc>().state;
      await http.post(
              Uri.parse('http://10.192.9.11:1880/api/Logout'),
              // Uri.parse('http://techpack-iot.duckdns.org:1880/api/Logout'),
              body: jsonEncode({'email': email}),
              headers: {'Content-Type': 'application/json'},
          );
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
