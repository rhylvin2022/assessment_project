part of swagger.api;

class Location {
  String? name;

  Location();

  Location.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() => {'name': name};
}
