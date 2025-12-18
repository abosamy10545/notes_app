class Model {
  final int? id;
  final String title;
  final String description;

  const Model({this.id, required this.title, required this.description});

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'description': description};
  }

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      id: json['id'],
      title: json['title'],
      description: json['description'],
    );
  }
}
