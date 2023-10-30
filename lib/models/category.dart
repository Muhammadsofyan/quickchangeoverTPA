class Category {
  int id = -1;
  String uuid = '';
  String name = '';
  String createdAt = '';
  String updatedAt = '';
  String totalTime = '';
  List<SubTasks>? subTasks;

  Category(
      {this.id = -1,
      this.uuid = '',
      this.name = '',
      this.createdAt = '',
      this.updatedAt = '',
      this.totalTime = '',
      this.subTasks});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    name = json['name'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    totalTime = json['total_time'] ?? '';
    if (json['sub_tasks'] != null) {
      subTasks = <SubTasks>[];
      json['sub_tasks'].forEach((v) {
        subTasks!.add(SubTasks.fromJson(v));
      });
    } else {
      subTasks = <SubTasks>[];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['total_time'] = totalTime;
    if (subTasks != null) {
      data['sub_tasks'] = subTasks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubTasks {
  int id = -1;
  String uuid = '';
  int categoryId = -1;
  int roleId = -1;
  int? index;
  String name = '';
  int standardTime = 0;
  bool isParallel = false;
  bool isPreparation = false;

  SubTasks(
      {this.id = -1,
      this.uuid = '',
      this.categoryId = -1,
      this.roleId = -1,
      this.index,
      this.name = '',
      this.standardTime = 0,
      this.isParallel = false,
      this.isPreparation = false});

  SubTasks.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    categoryId = json['category_id'] ?? -1;
    roleId = json['role_id'] ?? -1;
    index = json['index'];
    name = json['name'] ?? '';
    standardTime = json['standard_time'] ?? 0;
    isParallel = json['is_parallel'] ?? false;
    isPreparation = json['is_preparation'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['category_id'] = categoryId;
    data['role_id'] = roleId;
    data['index'] = index;
    data['name'] = name;
    data['standard_time'] = standardTime;
    data['is_parallel'] = isParallel;
    data['is_preparation'] = isPreparation;
    return data;
  }
}
