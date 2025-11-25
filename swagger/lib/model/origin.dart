part of swagger.api;

class Origin {
  String? name;

  Origin();

  Origin.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() => {'name': name};
}
