import 'package:meta/meta.dart';

class Winner {
  final int? id;
  final int memberId;
  final String? date;
  final int period;

  Winner({
    this.id,
    required this.memberId,
    required this.date,
    required this.period,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'member_id': memberId,
      'date': date,
      'period': period,
    };
  }

  factory Winner.fromMap(Map<String, dynamic> map) {
    return Winner(
      id: map['id'],
      memberId: map['member_id'],
      date: map['date'],
      period: map['period'],
    );
  }

  Winner copyWith({
    int? id,
    int? memberId,
    String? date,
    int? period,
  }) {
    return Winner(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      date: date ?? this.date,
      period: period ?? this.period,
    );
  }
}
