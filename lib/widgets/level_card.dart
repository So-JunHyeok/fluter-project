import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/categories.dart';

class LevelCard extends StatelessWidget {
  final int totalPoints;
  final int todayPoints;

  const LevelCard({super.key, required this.totalPoints, required this.todayPoints});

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
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C6EF6), Color(0xFFA78BFA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    '${current.level}',
                    style: GoogleFonts.outfit(
                      fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(current.name,
                    style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFFE8EAF2))),
                  Text('Lv.${current.level}',
                    style: GoogleFonts.dmMono(fontSize: 11, color: const Color(0xFF8890A8))),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${totalPoints.toString()} XP',
                    style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: const Color(0xFFA78BFA))),
                  Text('총 XP', style: GoogleFonts.dmMono(fontSize: 11, color: const Color(0xFF8890A8))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$totalPoints / ${next.min} XP',
                style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),
              Text('다음: ${next.name}',
                style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFF1C2030),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9D8BF8)),
            ),
          ),
        ],
      ),
    );
  }
}