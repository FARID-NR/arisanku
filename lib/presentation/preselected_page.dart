import 'package:arisanku/bloc/member/member_bloc.dart';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/common/database/preselected.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PreselectedPage extends StatelessWidget {
  const PreselectedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('P.Manual'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              context.read<MemberBloc>().add(const MemberEvent.clearPreselectedMember());
            },
          ),
        ],
      ),
      body: BlocBuilder<MemberBloc, MemberState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (members, preselectedMemberId) {
              if (members.isEmpty) {
                return const Center(child: Text('Belum ada peserta'));
              }
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  final isPreselected = preselectedMemberId == member.id;
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(
                        member.name,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      trailing: isPreselected
                          ? const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            )
                          : null,
                      onTap: () {
                        context.read<MemberBloc>().add(
                              MemberEvent.preselectMember(
                                preselected: Preselected(
                                  id: null,
                                  memberId: member.id!,
                                  period: 1,
                                  isConfirmed: 0,
                                ),
                              ),
                            );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${member.name} terpilih'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
            error: (message) => Center(child: Text('Error: $message')),
            winnersLoaded: (winners) => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
