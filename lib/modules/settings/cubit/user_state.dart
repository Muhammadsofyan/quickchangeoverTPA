part of 'user_cubit.dart';

enum UserStatus { initial, loading, success, failed }

extension UserStatusX on UserStatus {
  bool get isInitial => this == UserStatus.initial;
  bool get isLoading => this == UserStatus.loading;
  bool get isSuccess => this == UserStatus.success;
  bool get isFailed => this == UserStatus.failed;
}

final class UserState extends Equatable {
  const UserState({
    this.userStatus = UserStatus.initial,
    this.user,
  });

  final UserStatus userStatus;
  final User? user;

  UserState copyWith({
    UserStatus? userStatus,
    User? user,
  }) {
    return UserState(
      userStatus: userStatus ?? this.userStatus,
      user: user ?? this.user,
    );
  }

  @override
  List<Object> get props => [userStatus];
}
