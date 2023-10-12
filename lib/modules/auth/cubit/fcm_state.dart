part of 'fcm_cubit.dart';

enum FcmStatus { initial, loading, success, failed }

extension FcmStatusX on FcmStatus {
  bool get isInitial => this == FcmStatus.initial;
  bool get isLoading => this == FcmStatus.loading;
  bool get isSuccess => this == FcmStatus.success;
  bool get isFailed => this == FcmStatus.failed;
}

final class FcmState extends Equatable {
  const FcmState({
    this.fcmStatus = FcmStatus.initial,
  });

  final FcmStatus fcmStatus;

  FcmState copyWith({
    FcmStatus? fcmStatus,
  }) {
    return FcmState(
      fcmStatus: fcmStatus ?? this.fcmStatus,
    );
  }

  @override
  List<Object> get props => [fcmStatus];
}
