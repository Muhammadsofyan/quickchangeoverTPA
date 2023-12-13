import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:quick_change_over/repositories/task_repository.dart';
import 'package:quick_change_over/utils/custom_toast.dart';

part 'subtask_state.dart';

class SubtaskCubit extends Cubit<SubtaskState> {
  SubtaskCubit() : super(SubtaskState());

  final _repo = TaskRepository();

  Future<void> startSubtask({
    required String subtaskUuid,
    required bool isPreparation,
    required int roleId,
    required int taskId,
    required int timeNotif,
    required int additionalTime,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.startSubtaskR(subtaskUuid: subtaskUuid);

      if (response.statusCode == 200) {
        if (isPreparation) {
          emit(state.copyWith(status: SubtaskStatus.success));
          emit(state.copyWith(status: SubtaskStatus.initial));
        } else {
          final date = DateTime.now().add(Duration(minutes: timeNotif));
          var dateC = DateFormat('yyyy-MM-dd HH:mm:ss').format(date);

          storeNotif(
            notifType: 1,
            roleId: roleId,
            taskId: taskId,
            notifyAt: dateC,
            additionalTime: additionalTime,
          );
        }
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
    required bool isPreparation,
    required int roleId,
    required List<int> nextSubtask,
    required int taskId,
    required int timeNotif,
    required String startTime,
    required int additionalTime,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.endSubtaskR(subtaskUuid: subtaskUuid);

      if (response.statusCode == 200) {
        if (isPreparation) {
          emit(state.copyWith(status: SubtaskStatus.success));
          emit(state.copyWith(status: SubtaskStatus.initial));
        } else {
          if (nextSubtask.isNotEmpty) {
            final date =
                DateTime.parse(startTime).add(Duration(minutes: timeNotif));
            //if date < total time + additional time
            if (DateTime.now().isBefore(date)) {
              final now1min = DateTime.now().add(const Duration(minutes: 1));
              var dateC = DateFormat('yyyy-MM-dd HH:mm:ss').format(now1min);
              for (var next in nextSubtask) {
                //if more than 1 means paralel
                storeNotif(
                  notifType: 0,
                  roleId: next,
                  taskId: taskId,
                  notifyAt: dateC,
                  additionalTime: additionalTime,
                );
              }
            }
          }

          emit(state.copyWith(status: SubtaskStatus.success));
          emit(state.copyWith(status: SubtaskStatus.initial));
        }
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
    required int additionalTime,
  }) async {
    emit(state.copyWith(status: SubtaskStatus.loading));
    try {
      final response = await _repo.storeNotif(
        notifType: notifType,
        roleId: roleId,
        taskId: taskId,
        notifyAt: notifyAt,
        additionalTime: additionalTime,
      );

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
