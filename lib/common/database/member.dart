import 'package:meta/meta.dart';

class Member {
  final int? id;
  final String name;

  Member({
    this.id,
    required this.name
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'],
      name: map['name']
    );
  }

  Member copyWith({
    int? id,
    String? name
  }) {
    return Member(
      id: id ?? this.id,
      name: name ?? this.name
    );
  }
}
