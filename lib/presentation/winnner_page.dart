import 'dart:async';
import 'dart:math';
import 'package:arisanku/bloc/member/member_bloc.dart';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/presentation/preselected_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';
import 'package:flutter_crazy_fortune_wheel/flutter_crazy_fortune_wheel.dart';

class WinnerPage extends StatefulWidget {
  const WinnerPage({super.key});

  @override
  State<WinnerPage> createState() => _WinnerPageState();
}

class _WinnerPageState extends State<WinnerPage> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animation;

  int _winnerIndex = 0;
  bool _isSpinning = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..addListener(() {
        if (_animationController.isCompleted) {
          setState(() {
            _isSpinning = false;
          });
        }
      });
      
    _animation = _animationController.drive(CurveTween(curve: FortuneWheelCurve()));

    context.read<MemberBloc>().add(const MemberEvent.getMember());
    context.read<MemberBloc>().add(const MemberEvent.getPreselectedMember());
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startSpin(List<Member> members, Member? preselectedWinner) {
    if (members.isEmpty || _isSpinning) return;

    setState(() {
      _isSpinning = true;
    });

    final int selectedIndex;
    if (preselectedWinner != null) {
      selectedIndex = members.indexWhere((member) => member.id == preselectedWinner.id);
    } else {
      selectedIndex = Random().nextInt(members.length);
    }

    setState(() {
      _winnerIndex = selectedIndex;
    });

    _animationController.reset();
    _animationController.forward().then((_) {
      if (!mounted) return;
      // Panggil modal setelah animasi selesai
      _showWinnerModal(members[_winnerIndex].name);
      context.read<MemberBloc>().add(const MemberEvent.clearPreselectedMember());
    });
  }

  void _showWinnerModal(String winnerName) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Selamat! Pemenang Arisan adalah:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                winnerName,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Tutup'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Pemenang'),
        centerTitle: true,
      ),
      body: BlocBuilder<MemberBloc, MemberState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (members, preselectedMemberId) {
              Member? preselectedMember;
              if (preselectedMemberId != null) {
                preselectedMember = members.firstWhereOrNull((member) => member.id == preselectedMemberId);
              }
              
              if (members.isEmpty) {
                return const Center(child: Text("Tidak ada anggota terdaftar."));
              }

              final List<Widget> wheelItems = members
                  .map((member) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          member.name,
                          style: const TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ))
                  .toList();

              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SlicedWheel(
                          animation: _animation,
                          winnerIndex: _winnerIndex,
                          children: wheelItems,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      onPressed: _isSpinning
                          ? null
                          : () => _startSpin(members, preselectedMember),
                      icon: const Icon(Icons.casino),
                      label: const Text(
                        'Mulai Kocok',
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isSpinning ? Colors.grey : Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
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