import 'package:quick_change_over/models/base_response.dart';
import 'package:quick_change_over/models/task.dart';

import '../helpers/base_repository.dart';
import '../utils/api.dart';

class TaskRepository extends BaseRepository {
  Future<BaseResponse> getTaskListR({required int page}) async {
    final response = await fetch(kApiTask, queryParameters: {
      'page': page,
    });

    if (response.statusCode == 200) {
      final List<Task> data =
          List.from(response.data).map((e) => Task.fromJson(e)).toList();

      return BaseResponse(
        statusCode: response.statusCode,
        data: data,
      );
    }

    return response;
  }

  Future<BaseResponse> getTaskDetailR({required String taskId}) async {
    final response = await fetch('$kApiTask/$taskId');

    if (response.statusCode == 200) {
      final Task data = Task.fromJson(response.data);

      return BaseResponse(
        statusCode: response.statusCode,
        data: data,
      );
    }

    return response;
  }
}
