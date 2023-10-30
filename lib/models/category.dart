class Category {
  int? id;
  String? uuid;
  String? name;
  String? createdAt;
  String? updatedAt;
  String? totalTime;
  List<SubTasks>? subTasks;

  Category(
      {this.id,
      this.uuid,
      this.name,
      this.createdAt,
      this.updatedAt,
      this.totalTime,
      this.subTasks});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    totalTime = json['total_time'];
    if (json['sub_tasks'] != null) {
      subTasks = <SubTasks>[];
      json['sub_tasks'].forEach((v) {
        subTasks!.add(SubTasks.fromJson(v));
      });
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
  int? id;
  String? uuid;
  int? categoryId;
  int? roleId;
  int? index;
  String? name;
  int? standardTime;
  bool? isParallel;
  bool? isPreparation;

  SubTasks(
      {this.id,
      this.uuid,
      this.categoryId,
      this.roleId,
      this.index,
      this.name,
      this.standardTime,
      this.isParallel,
      this.isPreparation});

  SubTasks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    categoryId = json['category_id'];
    roleId = json['role_id'];
    index = json['index'];
    name = json['name'];
    standardTime = json['standard_time'];
    isParallel = json['is_parallel'];
    isPreparation = json['is_preparation'];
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
