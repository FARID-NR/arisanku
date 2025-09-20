class Preselected {
  final int? id;
  final int memberId;
  final int period;
  final int isConfirmed;

  Preselected({this.id, required this.memberId, required this.period, this.isConfirmed = 0});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'member_id': memberId,
      'period': period,
      'is_confirmed': isConfirmed,
    };
  }

  factory Preselected.fromMap(Map<String, dynamic> map) {
    return Preselected(
      id: map['id'],
      memberId: map['member_id'],
      period: map['period'],
      isConfirmed: map['is_confirmed'],
    );
  }
}