part of swagger.api;

class SampleCharacter {
  int? id;
  String? name;
  String? status;
  String? species;
  String? gender;
  String? image;
  Origin? origin;
  Location? location;

  SampleCharacter();

  SampleCharacter.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    species = json['species'];
    gender = json['gender'];
    image = json['image'];
    origin = json['origin'] != null ? Origin.fromJson(json['origin']) : null;
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'status': status,
        'species': species,
        'gender': gender,
        'image': image,
        'origin': origin?.toJson(),
        'location': location?.toJson(),
      };

  static List<SampleCharacter> listFromJson(List<dynamic>? json) => json == null
      ? []
      : json.map((value) => SampleCharacter.fromJson(value)).toList();
}
