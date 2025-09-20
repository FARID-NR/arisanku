import 'package:arisanku/common/database/database_helper.dart';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/common/database/preselected.dart';
import 'package:arisanku/common/database/winner.dart';
import 'package:dartz/dartz.dart';

class MemberLocalDatasource {
  final DatabaseHelper _dbHelper;

  MemberLocalDatasource(this._dbHelper);

  Future<Either<String, Member>> addMember(Member member) async {
    try {
      final id = await _dbHelper.insertMember(member);
      final newMember = member.copyWith(id: id);
      return Right(newMember);
    } catch (e) {
      return Left('Failed to add member: ${e.toString()}');
    }
  }

  Future<Either<String, List<Member>>> getMembers() async {
    try {
      final members = await _dbHelper.getMembers();
      return Right(members);
    } catch (e) {
      return Left('Failed to get members: ${e.toString()}');
    }
  }

  Future<Either<String, void>> deleteMember(int id) async {
    try {
      await _dbHelper.deleteMember(id);
      return const Right(null);
    } catch (e) {
      return Left('Failed to delete member: ${e.toString()}');
    }
  }

  Future<Either<String, void>> preselectWinner(Preselected preselected) async {
    try {
      // Hapus data preselected yang lama sebelum menyisipkan yang baru
      await _dbHelper.deleteAllPreselected();
      await _dbHelper.insertPreselected(preselected);
      return const Right(null);
    } catch (e) {
      return Left('Failed to preselect winner: ${e.toString()}');
    }
  }

  Future<Either<String, List<Preselected>>> getPreselected() async {
    try {
      final preselected = await _dbHelper.getPreselected();
      return Right(preselected);
    } catch (e) {
      return Left('Failed to get preselected winner: ${e.toString()}');
    }
  }

  Future<Either<String, void>> deleteAllPreselected() async {
    try {
      await _dbHelper.deleteAllPreselected();
      return const Right(null);
    } catch (e) {
      return Left('Failed to delete all preselected: ${e.toString()}');
    }
  }

  Future<Either<String, Winner>> insertWinner(Winner winner) async {
    try {
      final id = await _dbHelper.insertWinner(winner);
      final newWinner = winner.copyWith(id: id);
      return Right(newWinner);
    } catch (e) {
      return Left('Failed to insert winner: ${e.toString()}');
    }
  }

  Future<Either<String, List<Winner>>> getWinners() async {
    try {
      final winners = await _dbHelper.getWinners();
      return Right(winners);
    } catch (e) {
      return Left('Failed to get winners: ${e.toString()}');
    }
  }
}
