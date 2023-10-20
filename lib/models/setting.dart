class Setting {
  int id = -1;
  String uuid = '';
  String name = '';
  String createdAt = '';
  String updatedAt = '';

  Setting({
    this.id = -1,
    this.uuid = '',
    this.name = '',
    this.createdAt = '',
    this.updatedAt = '',
  });

  Setting.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? -1;
    uuid = json['uuid'] ?? '';
    name = json['name'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

enum SettingType { item, mold, machine, category }
