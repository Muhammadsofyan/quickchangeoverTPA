import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'prep_subtask_state.dart';

class PrepSubtaskCubit extends Cubit<PrepSubtaskState> {
  PrepSubtaskCubit() : super(PrepSubtaskState());

  void changeCleaning(bool value) async {
    emit(state.copyWith(cleaning: value));
  }

  void changeCheckA(bool value) async {
    emit(state.copyWith(checkA: value));
  }

  void changeCheckB(bool value) async {
    emit(state.copyWith(checkB: value));
  }
}
