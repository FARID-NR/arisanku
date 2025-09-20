import 'package:arisanku/bloc/member/member_bloc.dart';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/common/widgets/custom_text_field.dart';
import 'package:arisanku/presentation/preselected_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ParticipantsPage extends StatefulWidget {
  const ParticipantsPage({super.key});

  @override
  State<ParticipantsPage> createState() => _ParticipantsPageState();
}

class _ParticipantsPageState extends State<ParticipantsPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<MemberBloc>().add(const MemberEvent.getMember());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _addMember() {
    if (_nameController.text.isNotEmpty) {
      context.read<MemberBloc>().add(
            MemberEvent.addMember(
              member: Member(
                id: null,
                name: _nameController.text,
              ),
            ),
          );
      _nameController.clear();
      _phoneController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Peserta Arisan'),
      ),
      body: BlocBuilder<MemberBloc, MemberState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _nameController,
                      label: 'Nama Peserta',
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 10),
                    // CustomTextField(
                    //   controller: _phoneController,
                    //   label: 'Nomor Telepon (Opsional)',
                    //   icon: Icons.phone,
                    //   keyboardType: TextInputType.phone,
                    // ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addMember,
                      child: const Text('Tambah'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
                  ],
                ),
              ),
              state.when(
                initial: () => const SizedBox(),
                loading: () => const Expanded(child: Center(child: CircularProgressIndicator())),
                loaded: (members, preselectedMember) {
                  if (members.isEmpty) {
                    return const Expanded(
                      child: Center(
                        child: Text('Belum ada peserta'),
                      ),
                    );
                  }
                  return Expanded(
                    child: ListView.builder(
                      itemCount: members.length,
                      itemBuilder: (context, index) {
                        final member = members[index];
                        return ListTile(
                          title: Text(member.name),
                          // subtitle: member.phone != null ? Text(member.phone!) : null,
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              context.read<MemberBloc>().add(
                                    MemberEvent.removeMember(
                                      userId: member.id!,
                                    ),
                                  );
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
                error: (message) => const Expanded(
                  child: Center(
                    child: Text('Gagal memuat data.'),
                  ),
                ),
                winnersLoaded: (winners) => const SizedBox.shrink(),
              ),

              ElevatedButton(
                      onPressed: () {
                        // Navigasi ke halaman untuk memilih nama secara manual
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => PreselectedPage(),
                          ),
                        );
                      },
                      child: const Text('P.Manual'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
            ],
          );
        },
      ),
    );
  }
}
