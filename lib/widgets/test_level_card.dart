import 'package:flutter/material.dart';
import '../constants/categories.dart';
import 'package:google_fonts/google_fonts.dart';

class TestLevelCard extends StatelessWidget {
  final int totalPoints;
  final int todayPoints;

  const TestLevelCard({super.key, required this.totalPoints, required this.todayPoints});

 @override
  Widget build(BuildContext context) {
   final info = getLevelInfo(totalPoints);
    final current = info['current'] as LevelInfo;
    final next = info['next'] as LevelInfo;
    final progress = info['progress'] as double;


    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF13161F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF252A3A)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7C6EF6), Color(0xFFA78BFA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    '${current.level}',
                     style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white,),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}