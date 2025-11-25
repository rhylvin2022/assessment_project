part of swagger.api;

class SampleRepositoryResponse {
  // String? type;
  //
  // String? setup;
  //
  // String? punchline;
  //
  // int? id;

  Info? info;
  List<SampleCharacter>? results;

  SampleRepositoryResponse();

  @override
  // String toString() {
  //   return 'SampleRepositoryResponse[type=$type, setup=$setup, punchline=$punchline, id=$id, ]';
  // }
  String toString() => 'SampleRepositoryResponse[info=$info, results=$results]';

  // SampleRepositoryResponse.fromJson(Map<String, dynamic> json) {
  //   if (json == null) return;
  //   type = json['type'];
  //   setup = json['setup'];
  //   punchline = json['punchline'];
  //   id = json['id'];
  // }
  SampleRepositoryResponse.fromJson(Map<String, dynamic>? json) {
    if (json == null) return;
    info = json['info'] != null ? Info.fromJson(json['info']) : null;
    results = json['results'] != null
        ? SampleCharacter.listFromJson(json['results'])
        : [];
  }
  Map<String, dynamic> toJson() => {
        'info': info,
        'results': results?.map((c) => c.toJson()).toList(),
      };

  static List<SampleRepositoryResponse> listFromJson(List<dynamic>? json) =>
      json == null
          ? []
          : json
              .map((value) => SampleRepositoryResponse.fromJson(value))
              .toList();

  static Map<String, SampleRepositoryResponse> mapFromJson(
      Map<String, Map<String, dynamic>> json) {
    var map = <String, SampleRepositoryResponse>{};
    if (json != null && json.isNotEmpty) {
      json.forEach((String key, Map<String, dynamic> value) =>
          map[key] = SampleRepositoryResponse.fromJson(value));
    }
    return map;
  }
}
