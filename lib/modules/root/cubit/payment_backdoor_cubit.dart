import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/mqtt_repository.dart';

part 'payment_backdoor_state.dart';

class PaymentBackdoorCubit extends Cubit<PaymentBackdoorState> {
  PaymentBackdoorCubit() : super(PaymentBackdoorState());

  Future<void> setPaymentBackdoor() async {
    emit(state.copyWith(status: PaymentBackdoorStatus.loading));
    var repo = MqttRepository();
    var isOke = repo.isOk();
    if (isOke) {
      emit(state.copyWith(status: PaymentBackdoorStatus.failed));
    } else {
      emit(state.copyWith(status: PaymentBackdoorStatus.success));
    }
  }
}
