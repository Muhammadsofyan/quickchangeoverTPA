class Task {
  int id = -1;
  String uuid = '';
  int categoryId = -1;
  int index = -1;
  String name = '';
  int taskRoleId = -1;
  int standardTime = -1;
  int isParalel = -1;
  String category = '';
  String item = '';
  String machine = '';
  String status = '';
  String startAt = '';
  String endAt = '';
  String startedAt = '';
  String createdAt = '';
  String updatedAt = '';

  Task(
      {this.id = -1,
      this.uuid = '',
      this.categoryId = -1,
      this.index = -1,
      this.name = '',
      this.taskRoleId = -1,
      this.standardTime = -1,
      this.isParalel = -1,
      this.category = '',
      this.item = '',
      this.machine = '',
      this.status = '',
      this.startAt = '',
      this.endAt = '',
      this.startedAt = '',
      this.createdAt = '',
      this.updatedAt = ''});

  Task.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    categoryId = json['category_id'] ?? -1;
    index = json['index'] ?? -1;
    name = json['name'] ?? '';
    taskRoleId = json['task_role_id'] ?? -1;
    standardTime = json['standard_time'] ?? -1;
    isParalel = json['is_paralel'] ?? -1;
    category = json['category'] ?? '';
    item = json['item'] ?? '';
    machine = json['machine'] ?? '';
    status = json['status'] ?? '';
    startAt = json['start_at'] ?? '';
    endAt = json['end_at'] ?? '';
    startedAt = json['started_at'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['category_id'] = categoryId;
    data['index'] = index;
    data['name'] = name;
    data['task_role_id'] = taskRoleId;
    data['standard_time'] = standardTime;
    data['is_paralel'] = isParalel;
    data['category'] = category;
    data['item'] = item;
    data['machine'] = machine;
    data['status'] = status;
    data['start_at'] = startAt;
    data['end_at'] = endAt;
    data['started_at'] = startedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
