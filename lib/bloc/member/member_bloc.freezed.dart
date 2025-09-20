// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MemberEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent()';
}


}

/// @nodoc
class $MemberEventCopyWith<$Res>  {
$MemberEventCopyWith(MemberEvent _, $Res Function(MemberEvent) __);
}


/// Adds pattern-matching-related methods to [MemberEvent].
extension MemberEventPatterns on MemberEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _AddMember value)?  addMember,TResult Function( _GetMember value)?  getMember,TResult Function( _RemoveMember value)?  removeMember,TResult Function( _PreselectMember value)?  preselectMember,TResult Function( _GetPreselectedMember value)?  getPreselectedMember,TResult Function( _ClearPreselectedMember value)?  clearPreselectedMember,TResult Function( _SaveWinner value)?  saveWinner,TResult Function( _GetWinners value)?  getWinners,TResult Function( _DeletePreselected value)?  deletePreselected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _AddMember() when addMember != null:
return addMember(_that);case _GetMember() when getMember != null:
return getMember(_that);case _RemoveMember() when removeMember != null:
return removeMember(_that);case _PreselectMember() when preselectMember != null:
return preselectMember(_that);case _GetPreselectedMember() when getPreselectedMember != null:
return getPreselectedMember(_that);case _ClearPreselectedMember() when clearPreselectedMember != null:
return clearPreselectedMember(_that);case _SaveWinner() when saveWinner != null:
return saveWinner(_that);case _GetWinners() when getWinners != null:
return getWinners(_that);case _DeletePreselected() when deletePreselected != null:
return deletePreselected(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _AddMember value)  addMember,required TResult Function( _GetMember value)  getMember,required TResult Function( _RemoveMember value)  removeMember,required TResult Function( _PreselectMember value)  preselectMember,required TResult Function( _GetPreselectedMember value)  getPreselectedMember,required TResult Function( _ClearPreselectedMember value)  clearPreselectedMember,required TResult Function( _SaveWinner value)  saveWinner,required TResult Function( _GetWinners value)  getWinners,required TResult Function( _DeletePreselected value)  deletePreselected,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _AddMember():
return addMember(_that);case _GetMember():
return getMember(_that);case _RemoveMember():
return removeMember(_that);case _PreselectMember():
return preselectMember(_that);case _GetPreselectedMember():
return getPreselectedMember(_that);case _ClearPreselectedMember():
return clearPreselectedMember(_that);case _SaveWinner():
return saveWinner(_that);case _GetWinners():
return getWinners(_that);case _DeletePreselected():
return deletePreselected(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _AddMember value)?  addMember,TResult? Function( _GetMember value)?  getMember,TResult? Function( _RemoveMember value)?  removeMember,TResult? Function( _PreselectMember value)?  preselectMember,TResult? Function( _GetPreselectedMember value)?  getPreselectedMember,TResult? Function( _ClearPreselectedMember value)?  clearPreselectedMember,TResult? Function( _SaveWinner value)?  saveWinner,TResult? Function( _GetWinners value)?  getWinners,TResult? Function( _DeletePreselected value)?  deletePreselected,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _AddMember() when addMember != null:
return addMember(_that);case _GetMember() when getMember != null:
return getMember(_that);case _RemoveMember() when removeMember != null:
return removeMember(_that);case _PreselectMember() when preselectMember != null:
return preselectMember(_that);case _GetPreselectedMember() when getPreselectedMember != null:
return getPreselectedMember(_that);case _ClearPreselectedMember() when clearPreselectedMember != null:
return clearPreselectedMember(_that);case _SaveWinner() when saveWinner != null:
return saveWinner(_that);case _GetWinners() when getWinners != null:
return getWinners(_that);case _DeletePreselected() when deletePreselected != null:
return deletePreselected(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Member member)?  addMember,TResult Function()?  getMember,TResult Function( int userId)?  removeMember,TResult Function( Preselected preselected)?  preselectMember,TResult Function()?  getPreselectedMember,TResult Function()?  clearPreselectedMember,TResult Function( Member winner)?  saveWinner,TResult Function()?  getWinners,TResult Function()?  deletePreselected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _AddMember() when addMember != null:
return addMember(_that.member);case _GetMember() when getMember != null:
return getMember();case _RemoveMember() when removeMember != null:
return removeMember(_that.userId);case _PreselectMember() when preselectMember != null:
return preselectMember(_that.preselected);case _GetPreselectedMember() when getPreselectedMember != null:
return getPreselectedMember();case _ClearPreselectedMember() when clearPreselectedMember != null:
return clearPreselectedMember();case _SaveWinner() when saveWinner != null:
return saveWinner(_that.winner);case _GetWinners() when getWinners != null:
return getWinners();case _DeletePreselected() when deletePreselected != null:
return deletePreselected();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Member member)  addMember,required TResult Function()  getMember,required TResult Function( int userId)  removeMember,required TResult Function( Preselected preselected)  preselectMember,required TResult Function()  getPreselectedMember,required TResult Function()  clearPreselectedMember,required TResult Function( Member winner)  saveWinner,required TResult Function()  getWinners,required TResult Function()  deletePreselected,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _AddMember():
return addMember(_that.member);case _GetMember():
return getMember();case _RemoveMember():
return removeMember(_that.userId);case _PreselectMember():
return preselectMember(_that.preselected);case _GetPreselectedMember():
return getPreselectedMember();case _ClearPreselectedMember():
return clearPreselectedMember();case _SaveWinner():
return saveWinner(_that.winner);case _GetWinners():
return getWinners();case _DeletePreselected():
return deletePreselected();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Member member)?  addMember,TResult? Function()?  getMember,TResult? Function( int userId)?  removeMember,TResult? Function( Preselected preselected)?  preselectMember,TResult? Function()?  getPreselectedMember,TResult? Function()?  clearPreselectedMember,TResult? Function( Member winner)?  saveWinner,TResult? Function()?  getWinners,TResult? Function()?  deletePreselected,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _AddMember() when addMember != null:
return addMember(_that.member);case _GetMember() when getMember != null:
return getMember();case _RemoveMember() when removeMember != null:
return removeMember(_that.userId);case _PreselectMember() when preselectMember != null:
return preselectMember(_that.preselected);case _GetPreselectedMember() when getPreselectedMember != null:
return getPreselectedMember();case _ClearPreselectedMember() when clearPreselectedMember != null:
return clearPreselectedMember();case _SaveWinner() when saveWinner != null:
return saveWinner(_that.winner);case _GetWinners() when getWinners != null:
return getWinners();case _DeletePreselected() when deletePreselected != null:
return deletePreselected();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements MemberEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.started()';
}


}




/// @nodoc


class _AddMember implements MemberEvent {
  const _AddMember({required this.member});
  

 final  Member member;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddMemberCopyWith<_AddMember> get copyWith => __$AddMemberCopyWithImpl<_AddMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddMember&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,member);

@override
String toString() {
  return 'MemberEvent.addMember(member: $member)';
}


}

/// @nodoc
abstract mixin class _$AddMemberCopyWith<$Res> implements $MemberEventCopyWith<$Res> {
  factory _$AddMemberCopyWith(_AddMember value, $Res Function(_AddMember) _then) = __$AddMemberCopyWithImpl;
@useResult
$Res call({
 Member member
});




}
/// @nodoc
class __$AddMemberCopyWithImpl<$Res>
    implements _$AddMemberCopyWith<$Res> {
  __$AddMemberCopyWithImpl(this._self, this._then);

  final _AddMember _self;
  final $Res Function(_AddMember) _then;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? member = null,}) {
  return _then(_AddMember(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member,
  ));
}


}

/// @nodoc


class _GetMember implements MemberEvent {
  const _GetMember();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMember);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.getMember()';
}


}




/// @nodoc


class _RemoveMember implements MemberEvent {
  const _RemoveMember({required this.userId});
  

 final  int userId;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveMemberCopyWith<_RemoveMember> get copyWith => __$RemoveMemberCopyWithImpl<_RemoveMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveMember&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'MemberEvent.removeMember(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$RemoveMemberCopyWith<$Res> implements $MemberEventCopyWith<$Res> {
  factory _$RemoveMemberCopyWith(_RemoveMember value, $Res Function(_RemoveMember) _then) = __$RemoveMemberCopyWithImpl;
@useResult
$Res call({
 int userId
});




}
/// @nodoc
class __$RemoveMemberCopyWithImpl<$Res>
    implements _$RemoveMemberCopyWith<$Res> {
  __$RemoveMemberCopyWithImpl(this._self, this._then);

  final _RemoveMember _self;
  final $Res Function(_RemoveMember) _then;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_RemoveMember(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _PreselectMember implements MemberEvent {
  const _PreselectMember({required this.preselected});
  

 final  Preselected preselected;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreselectMemberCopyWith<_PreselectMember> get copyWith => __$PreselectMemberCopyWithImpl<_PreselectMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreselectMember&&(identical(other.preselected, preselected) || other.preselected == preselected));
}


@override
int get hashCode => Object.hash(runtimeType,preselected);

@override
String toString() {
  return 'MemberEvent.preselectMember(preselected: $preselected)';
}


}

/// @nodoc
abstract mixin class _$PreselectMemberCopyWith<$Res> implements $MemberEventCopyWith<$Res> {
  factory _$PreselectMemberCopyWith(_PreselectMember value, $Res Function(_PreselectMember) _then) = __$PreselectMemberCopyWithImpl;
@useResult
$Res call({
 Preselected preselected
});




}
/// @nodoc
class __$PreselectMemberCopyWithImpl<$Res>
    implements _$PreselectMemberCopyWith<$Res> {
  __$PreselectMemberCopyWithImpl(this._self, this._then);

  final _PreselectMember _self;
  final $Res Function(_PreselectMember) _then;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? preselected = null,}) {
  return _then(_PreselectMember(
preselected: null == preselected ? _self.preselected : preselected // ignore: cast_nullable_to_non_nullable
as Preselected,
  ));
}


}

/// @nodoc


class _GetPreselectedMember implements MemberEvent {
  const _GetPreselectedMember();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetPreselectedMember);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.getPreselectedMember()';
}


}




/// @nodoc


class _ClearPreselectedMember implements MemberEvent {
  const _ClearPreselectedMember();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearPreselectedMember);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.clearPreselectedMember()';
}


}




/// @nodoc


class _SaveWinner implements MemberEvent {
  const _SaveWinner({required this.winner});
  

 final  Member winner;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveWinnerCopyWith<_SaveWinner> get copyWith => __$SaveWinnerCopyWithImpl<_SaveWinner>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveWinner&&(identical(other.winner, winner) || other.winner == winner));
}


@override
int get hashCode => Object.hash(runtimeType,winner);

@override
String toString() {
  return 'MemberEvent.saveWinner(winner: $winner)';
}


}

/// @nodoc
abstract mixin class _$SaveWinnerCopyWith<$Res> implements $MemberEventCopyWith<$Res> {
  factory _$SaveWinnerCopyWith(_SaveWinner value, $Res Function(_SaveWinner) _then) = __$SaveWinnerCopyWithImpl;
@useResult
$Res call({
 Member winner
});




}
/// @nodoc
class __$SaveWinnerCopyWithImpl<$Res>
    implements _$SaveWinnerCopyWith<$Res> {
  __$SaveWinnerCopyWithImpl(this._self, this._then);

  final _SaveWinner _self;
  final $Res Function(_SaveWinner) _then;

/// Create a copy of MemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? winner = null,}) {
  return _then(_SaveWinner(
winner: null == winner ? _self.winner : winner // ignore: cast_nullable_to_non_nullable
as Member,
  ));
}


}

/// @nodoc


class _GetWinners implements MemberEvent {
  const _GetWinners();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetWinners);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.getWinners()';
}


}




/// @nodoc


class _DeletePreselected implements MemberEvent {
  const _DeletePreselected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletePreselected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberEvent.deletePreselected()';
}


}




/// @nodoc
mixin _$MemberState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberState()';
}


}

/// @nodoc
class $MemberStateCopyWith<$Res>  {
$MemberStateCopyWith(MemberState _, $Res Function(MemberState) __);
}


/// Adds pattern-matching-related methods to [MemberState].
extension MemberStatePatterns on MemberState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,TResult Function( _WinnersLoaded value)?  winnersLoaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _WinnersLoaded() when winnersLoaded != null:
return winnersLoaded(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,required TResult Function( _WinnersLoaded value)  winnersLoaded,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _WinnersLoaded():
return winnersLoaded(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,TResult? Function( _WinnersLoaded value)?  winnersLoaded,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _WinnersLoaded() when winnersLoaded != null:
return winnersLoaded(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Member> member,  int? preselectedMember)?  loaded,TResult Function( String message)?  error,TResult Function( List<Winner> winners)?  winnersLoaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.member,_that.preselectedMember);case _Error() when error != null:
return error(_that.message);case _WinnersLoaded() when winnersLoaded != null:
return winnersLoaded(_that.winners);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Member> member,  int? preselectedMember)  loaded,required TResult Function( String message)  error,required TResult Function( List<Winner> winners)  winnersLoaded,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.member,_that.preselectedMember);case _Error():
return error(_that.message);case _WinnersLoaded():
return winnersLoaded(_that.winners);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Member> member,  int? preselectedMember)?  loaded,TResult? Function( String message)?  error,TResult? Function( List<Winner> winners)?  winnersLoaded,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.member,_that.preselectedMember);case _Error() when error != null:
return error(_that.message);case _WinnersLoaded() when winnersLoaded != null:
return winnersLoaded(_that.winners);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements MemberState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberState.initial()';
}


}




/// @nodoc


class _Loading implements MemberState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MemberState.loading()';
}


}




/// @nodoc


class _Loaded implements MemberState {
  const _Loaded(final  List<Member> member, {this.preselectedMember}): _member = member;
  

 final  List<Member> _member;
 List<Member> get member {
  if (_member is EqualUnmodifiableListView) return _member;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_member);
}

 final  int? preselectedMember;

/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other._member, _member)&&(identical(other.preselectedMember, preselectedMember) || other.preselectedMember == preselectedMember));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_member),preselectedMember);

@override
String toString() {
  return 'MemberState.loaded(member: $member, preselectedMember: $preselectedMember)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $MemberStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<Member> member, int? preselectedMember
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? member = null,Object? preselectedMember = freezed,}) {
  return _then(_Loaded(
null == member ? _self._member : member // ignore: cast_nullable_to_non_nullable
as List<Member>,preselectedMember: freezed == preselectedMember ? _self.preselectedMember : preselectedMember // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _Error implements MemberState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'MemberState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $MemberStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WinnersLoaded implements MemberState {
  const _WinnersLoaded(final  List<Winner> winners): _winners = winners;
  

 final  List<Winner> _winners;
 List<Winner> get winners {
  if (_winners is EqualUnmodifiableListView) return _winners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_winners);
}


/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WinnersLoadedCopyWith<_WinnersLoaded> get copyWith => __$WinnersLoadedCopyWithImpl<_WinnersLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WinnersLoaded&&const DeepCollectionEquality().equals(other._winners, _winners));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_winners));

@override
String toString() {
  return 'MemberState.winnersLoaded(winners: $winners)';
}


}

/// @nodoc
abstract mixin class _$WinnersLoadedCopyWith<$Res> implements $MemberStateCopyWith<$Res> {
  factory _$WinnersLoadedCopyWith(_WinnersLoaded value, $Res Function(_WinnersLoaded) _then) = __$WinnersLoadedCopyWithImpl;
@useResult
$Res call({
 List<Winner> winners
});




}
/// @nodoc
class __$WinnersLoadedCopyWithImpl<$Res>
    implements _$WinnersLoadedCopyWith<$Res> {
  __$WinnersLoadedCopyWithImpl(this._self, this._then);

  final _WinnersLoaded _self;
  final $Res Function(_WinnersLoaded) _then;

/// Create a copy of MemberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? winners = null,}) {
  return _then(_WinnersLoaded(
null == winners ? _self._winners : winners // ignore: cast_nullable_to_non_nullable
as List<Winner>,
  ));
}


}

// dart format on
