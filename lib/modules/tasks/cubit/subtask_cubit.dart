import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/task_repository.dart';
import 'package:quick_change_over/utils/custom_toast.dart';

part 'subtask_state.dart';

class SubtaskCubit extends Cubit<SubtaskState> {
  SubtaskCubit() : super(SubtaskState());

  final _repo = TaskRepository();

  Future<void> startSubtask({
    required String subtaskUuid,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.startSubtaskR(subtaskUuid: subtaskUuid);

      if (response.statusCode == 200) {
        emit(state.copyWith(status: SubtaskStatus.success));
        emit(state.copyWith(status: SubtaskStatus.initial));
      } else {
        emit(state.copyWith(status: SubtaskStatus.failed));
        emit(state.copyWith(status: SubtaskStatus.initial));
      }
    } catch (e) {
      emit(state.copyWith(status: SubtaskStatus.failed));
      emit(state.copyWith(status: SubtaskStatus.initial));
    }
  }

  Future<void> endSubtask({
    required String subtaskUuid,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.endSubtaskR(subtaskUuid: subtaskUuid);

      if (response.statusCode == 200) {
        emit(state.copyWith(status: SubtaskStatus.success));
        emit(state.copyWith(status: SubtaskStatus.initial));
      } else {
        emit(state.copyWith(status: SubtaskStatus.failed));
        emit(state.copyWith(status: SubtaskStatus.initial));
      }
    } catch (e) {
      emit(state.copyWith(status: SubtaskStatus.failed));
      emit(state.copyWith(status: SubtaskStatus.initial));
    }
  }

  Future<void> updateAdditionalTime({
    required String subtaskUuid,
    required int time,
  }) async {
    final response =
        await _repo.updateAdditionalTime(subtaskUuid: subtaskUuid, time: time);

    if (response.statusCode != 200) {
      CustomToast.showToastError(
          'Terjadi kesalahan saat menambahkan waktu tambahan');
    }
  }

  Future<void> storeNotif({
    required int notifType,
    required int roleId,
    required int taskId,
    required String notifyAt,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.storeNotif(
          notifType: notifType,
          roleId: roleId,
          taskId: taskId,
          notifyAt: notifyAt);

      if (response.statusCode == 200) {
        emit(state.copyWith(status: SubtaskStatus.success));
        emit(state.copyWith(status: SubtaskStatus.initial));
      } else {
        emit(state.copyWith(status: SubtaskStatus.failed));
        emit(state.copyWith(status: SubtaskStatus.initial));
      }
    } catch (e) {
      emit(state.copyWith(status: SubtaskStatus.failed));
      emit(state.copyWith(status: SubtaskStatus.initial));
    }
  }
}
