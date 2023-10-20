class Subtask {
  int id = -1;
  String uuid = '';
  int categoryId = -1;
  int index = -1;
  String name = '';
  String note = '';
  int roleId = 2;
  int standardTime = 0;
  bool isParallel = false;
  bool isPreparation = false;
  String createdAt = '';
  String updatedAt = '';

  Subtask(
      {this.id = -1,
      this.uuid = '',
      this.categoryId = -1,
      this.index = -1,
      this.name = '',
      this.note = '',
      this.roleId = 2,
      this.standardTime = 0,
      this.isParallel = false,
      this.isPreparation = false,
      this.createdAt = '',
      this.updatedAt = ''});

  Subtask.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    categoryId = json['category_id'] ?? -1;
    index = json['index'] ?? -1;
    name = json['name'] ?? '';
    note = json['note'] ?? ''; //TODO add note json
    roleId = json['role_id'] ?? 2;
    standardTime = json['standard_time'] ?? 0;
    isParallel = json['is_parallel'] ?? false;
    isPreparation = json['is_preparation'] ?? false;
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
    data['role_id'] = roleId;
    data['standard_time'] = standardTime;
    data['is_parallel'] = isParallel;
    data['is_preparation'] = isPreparation;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
