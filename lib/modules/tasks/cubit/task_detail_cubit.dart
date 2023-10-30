import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_change_over/repositories/task_repository.dart';

import '../../../models/task.dart';
import '../../../utils/custom_toast.dart';

part 'task_detail_state.dart';

class TaskDetailCubit extends Cubit<TaskDetailState> {
  TaskDetailCubit() : super(TaskDetailState());

  final _repo = TaskRepository();

  Future<void> getTaskDetail({
    required String taskUuid,
  }) async {
    emit(state.copyWith(status: TaskDetailStatus.loading));
    try {
      final response = await _repo.getTaskDetailR(taskId: taskUuid);

      if (response.statusCode == 200) {
        final data = response.data as Task;

        emit(state.copyWith(
            status: TaskDetailStatus.success,
            task: data,
            isSnoozed: data.isSnoozed));
      } else {
        emit(state.copyWith(status: TaskDetailStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(status: TaskDetailStatus.failed));
    }
  }

  Future<void> changeSnoozed(
      {required String taskUuid, required bool isSnoozed}) async {
    emit(state.copyWith(
        editStatus: TaskEditStatus.loading, isSnoozed: isSnoozed));
    try {
      final response =
          await _repo.editSnoozedR(uuid: taskUuid, isSnoozed: isSnoozed);

      if (response.statusCode == 200) {
        emit(state.copyWith(editStatus: TaskEditStatus.success));
        CustomToast.showToastSuccess(
            'Berhasil ${(state.isSnoozed ? 'mengaktifkan' : 'menonaktifkan')} snoozed');
      } else {
        emit(state.copyWith(
            editStatus: TaskEditStatus.failed, isSnoozed: !isSnoozed));
      }
    } catch (e) {
      emit(state.copyWith(editStatus: TaskEditStatus.failed));
    }
  }

  Future<void> addNote(
      {required String taskUuid,
      required String subTaskUuid,
      required String note,
      required int roleId}) async {
    emit(state.copyWith(editStatus: TaskEditStatus.loading));
    try {
      final response = await _repo.editNoteR(
          taskUuid: taskUuid,
          subtaskUuid: subTaskUuid,
          roleId: roleId,
          note: note);

      if (response.statusCode == 200) {
        emit(state.copyWith(editStatus: TaskEditStatus.success));
        CustomToast.showToastSuccess('Berhasil menambah catatan');
      } else {
        emit(state.copyWith(editStatus: TaskEditStatus.failed));
      }
    } catch (e) {
      emit(state.copyWith(editStatus: TaskEditStatus.failed));
    }
  }
}
