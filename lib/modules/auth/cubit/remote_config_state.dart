part of 'remote_config_cubit.dart';

enum RemoteConfigStatus { initial, loading, success, failed, error }

extension RemoteConfigStatusX on RemoteConfigStatus {
  bool get isInitial => this == RemoteConfigStatus.initial;
  bool get isLoading => this == RemoteConfigStatus.loading;
  bool get isSuccess => this == RemoteConfigStatus.success;
  bool get isFailed => this == RemoteConfigStatus.failed;
  bool get isError => this == RemoteConfigStatus.error;
}

final class RemoteConfigState extends Equatable {
  const RemoteConfigState({
    this.pStatus = RemoteConfigStatus.initial,
    int? pInt,
  }) : pInt = pInt ?? -1;

  final RemoteConfigStatus pStatus;
  final int pInt;

  RemoteConfigState copyWith({
    RemoteConfigStatus? pStatus,
    int? pInt,
  }) {
    return RemoteConfigState(
      pStatus: pStatus ?? this.pStatus,
      pInt: pInt ?? this.pInt,
    );
  }

  @override
  List<Object> get props => [pStatus, pInt];
}
