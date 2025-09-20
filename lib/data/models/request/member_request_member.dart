class MemberRequestModel {
  final int idMember;
  final String name;

  MemberRequestModel({
    required this.idMember,
    required this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'idMember': idMember,
      'name': name
    };
  }
}
