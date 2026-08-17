import 'package:flutter/material.dart';
import 'package:flutter_application/widgets/test_level_card.dart';
import 'package:google_fonts/google_fonts.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => TestScreenState();
}

class TestScreenState extends State<TestScreen> {
  int _tabIndex = 0;
  int _totalPoints = 180;
  final int _streak = 7;

  //임시
  int _todayPoints = 50;

void _openAddModal() {

}

@override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = '${now.month}월 ${now.day}일';

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D12),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddModal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, size: 28, color: Colors.white),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: SafeArea(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _tabIndex == 0 ? '오늘의 스케줄' : '주간 스케줄',
                        style: GoogleFonts.outfit(
                          fontSize: 24, fontWeight: FontWeight.w800,
                          color: const Color(0xFFE8EAF2),
                        ),
                      ),
                      Text(
                        dateStr,
                        style: GoogleFonts.dmMono(fontSize: 11, color: const Color(0xFF8890A8)),
                      )
                    ],
                  ),
                   const Spacer(), //남는공간전부 차지해서 양쪽 공간 벌리기
                   Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(children: [
                        const Text('🔥', style: TextStyle(fontSize: 15)),
                        const SizedBox(width: 4),
                        Text('7일 연속',
                          style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFFFBBF24))),
                      ]),  
                      Text('오늘 + 350XP',
                        style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),                          
                    ],
                   )
                ],
              ),
              const SizedBox(height: 16),

              TestLevelCard(totalPoints: _totalPoints, todayPoints: _todayPoints)
            ],
          ),
        ))
    );
  }  
}