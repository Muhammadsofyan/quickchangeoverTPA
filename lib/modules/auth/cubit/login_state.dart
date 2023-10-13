part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failed }

extension LoginStatusX on LoginStatus {
  bool get isInitial => this == LoginStatus.initial;
  bool get isLoading => this == LoginStatus.loading;
  bool get isSuccess => this == LoginStatus.success;
  bool get isFailed => this == LoginStatus.failed;
}

final class LoginState extends Equatable {
  const LoginState({
    this.loginStatus = LoginStatus.initial,
    this.user,
  });

  final LoginStatus loginStatus;
  final User? user;

  LoginState copyWith({
    LoginStatus? loginStatus,
    User? user,
  }) {
    return LoginState(
      loginStatus: loginStatus ?? this.loginStatus,
      user: user ?? this.user,
    );
  }

  @override
  List<Object> get props => [loginStatus];
}
