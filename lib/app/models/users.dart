class Users {
  final int? id;
  final String? shortName, name, email;

  Users({this.id, this.shortName, this.name, this.email});

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(id: json['id'], shortName: json['short_name'], name: json['name'], email: json['email']);
  }
}
