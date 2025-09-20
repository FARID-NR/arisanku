part of 'member_bloc.dart';

@freezed
class MemberEvent with _$MemberEvent {
  const factory MemberEvent.started() = _Started;
  const factory MemberEvent.addMember({required Member member}) = _AddMember;
  const factory MemberEvent.getMember() = _GetMember;
  const factory MemberEvent.removeMember({required int userId}) = _RemoveMember;
  // const factory MemberEvent.preselectMember(Member member) = _PreselectMember;
  const factory MemberEvent.preselectMember({required Preselected preselected}) = _PreselectMember;
  const factory MemberEvent.getPreselectedMember() = _GetPreselectedMember;
  const factory MemberEvent.clearPreselectedMember() = _ClearPreselectedMember;
  const factory MemberEvent.saveWinner({required Member winner}) = _SaveWinner;
  const factory MemberEvent.getWinners() = _GetWinners;
  const factory MemberEvent.deletePreselected() = _DeletePreselected;
}