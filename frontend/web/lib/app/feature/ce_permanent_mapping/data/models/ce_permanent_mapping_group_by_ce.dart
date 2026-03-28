class GroupByCeModel {
  final String name;
  final int count;

  GroupByCeModel({required this.name, required this.count});

  factory GroupByCeModel.fromMap(MapEntry<String, int> entry) {
    return GroupByCeModel(name: entry.key, count: entry.value);
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "count": count,
      };
}
