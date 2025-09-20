import 'dart:async';
import 'dart:math';

import 'package:arisanku/common/database/database_helper.dart';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/common/database/preselected.dart';
import 'package:arisanku/common/database/winner.dart';
import 'package:arisanku/data/datasources/member_local_datasource.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_event.dart';
part 'member_state.dart';
part 'member_bloc.freezed.dart';

class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final MemberLocalDatasource _memberLocalDatasource =
      MemberLocalDatasource(DatabaseHelper());

  MemberBloc() : super(const MemberState.initial()) {
    on<_AddMember>((event, emit) async {
      emit(const MemberState.loading());
      final result = await _memberLocalDatasource.addMember(event.member);
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => add(const MemberEvent.getMember()),
      );
    });

    on<_RemoveMember>((event, emit) async {
      emit(const MemberState.loading());
      final result = await _memberLocalDatasource.deleteMember(event.userId);
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => add(const MemberEvent.getMember()),
      );
    });

    on<_GetMember>((event, emit) async {
      emit(const MemberState.loading());
      final result = await _memberLocalDatasource.getMembers();
      final preselectedResult = await _memberLocalDatasource.getPreselected();

      int? preselectedMemberId;
      preselectedResult.fold(
        (l) => emit(MemberState.error(l)),
        (r) {
          if (r.isNotEmpty) {
            preselectedMemberId = r.first.memberId;
          }
        },
      );

      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => emit(MemberState.loaded(r, preselectedMember: preselectedMemberId)),
      );
    });

    on<_PreselectMember>((event, emit) async {
      emit(const MemberState.loading());
      final result = await _memberLocalDatasource.preselectWinner(event.preselected);
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => add(const MemberEvent.getMember()),
      );
    });

    on<_GetPreselectedMember>((event, emit) async {
      final result = await _memberLocalDatasource.getPreselected();
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) {
          if (r != null && r.isNotEmpty) {
            final preselectedMemberId = r.first.memberId;
            emit(MemberState.loaded([], preselectedMember: preselectedMemberId));
          } else {
            emit(const MemberState.loaded([], preselectedMember: null));
          }
        },
      );
    });
    
    on<_ClearPreselectedMember>((event, emit) async {
      emit(const MemberState.loading());
      final result = await _memberLocalDatasource.deleteAllPreselected();
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => add(const MemberEvent.getMember()),
      );
    });

    on<_SaveWinner>((event, emit) async {
      final result = await _memberLocalDatasource.insertWinner(Winner(
          memberId: event.winner.id!,
          date: DateTime.now().toIso8601String(),
          period: 1,
      ));
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => null,
      );
    });

    on<_GetWinners>((event, emit) async {
      final result = await _memberLocalDatasource.getWinners();
      result.fold(
        (l) => emit(MemberState.error(l)),
        (r) => emit(MemberState.winnersLoaded(r)),
      );
    });
  }
}
