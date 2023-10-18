class Subtask {
  int id = -1;
  String uuid = '';
  int taskId = -1;
  int subTaskId = -1;
  int userId = -1;
  int index = -1;
  String name = '';
  String note = '';
  bool isParallel = false;
  int standardTime = 0;
  String? startedAt;
  String? endedAt;
  String? createdAt;
  String? updatedAt;

  Subtask(
      {this.id = -1,
      this.uuid = '',
      this.taskId = -1,
      this.subTaskId = -1,
      this.userId = -1,
      this.index = -1,
      this.name = '',
      this.note = '',
      this.isParallel = false,
      this.standardTime = 0,
      this.startedAt,
      this.endedAt,
      this.createdAt,
      this.updatedAt});

  Subtask.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    taskId = json['task_id'] ?? -1;
    subTaskId = json['sub_task_id'] ?? -1;
    userId = json['user_id'] ?? -1;
    index = json['index'] ?? -1;
    name = json['name'] ?? '';
    note = json['note'] ?? '';
    isParallel = json['is_parallel'] ?? false;
    standardTime = json['standard_time'] ?? 0;
    startedAt = json['started_at'];
    endedAt = json['ended_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['task_id'] = taskId;
    data['sub_task_id'] = subTaskId;
    data['user_id'] = userId;
    data['index'] = index;
    data['name'] = name;
    data['note'] = note;
    data['is_parallel'] = isParallel;
    data['standard_time'] = standardTime;
    data['started_at'] = startedAt;
    data['ended_at'] = endedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
