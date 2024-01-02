part of 'payment_backdoor_cubit.dart';

enum PaymentBackdoorStatus { initial, loading, success, failed }

extension PaymentBackdoorStatusX on PaymentBackdoorStatus {
  bool get isInitial => this == PaymentBackdoorStatus.initial;
  bool get isLoading => this == PaymentBackdoorStatus.loading;
  bool get isSuccess => this == PaymentBackdoorStatus.success;
  bool get isFailed => this == PaymentBackdoorStatus.failed;
}

final class PaymentBackdoorState extends Equatable {
  PaymentBackdoorState({
    this.status = PaymentBackdoorStatus.initial,
    DateTime? date,
  }) : date = date ?? DateTime(1999);

  final PaymentBackdoorStatus status;
  final DateTime date;

  PaymentBackdoorState copyWith({
    PaymentBackdoorStatus? status,
    DateTime? date,
  }) {
    return PaymentBackdoorState(
      status: status ?? this.status,
      date: date ?? this.date,
    );
  }

  @override
  List<Object> get props => [status, date];
}
