part of 'member_bloc.dart';

@freezed
class MemberState with _$MemberState {
  const factory MemberState.initial() = _Initial;
  const factory MemberState.loading() = _Loading;
  const factory MemberState.loaded(List<Member> member, {int? preselectedMember}) = _Loaded;
  const factory MemberState.error(String message) = _Error;
  const factory MemberState.winnersLoaded(List<Winner> winners) = _WinnersLoaded;
}
