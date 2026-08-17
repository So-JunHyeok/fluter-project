import 'package:flutter/material.dart';

class CategoryMeta {
  final String label;
  final Color color;
  final String icon;

  const CategoryMeta({
    required this.label,
    required this.color,
    required this.icon,
  });

  Color get bg => color.withOpacity(0.12);
}

const Map<String, CategoryMeta> categoryMeta = {
  'work':     CategoryMeta(label: '업무', color: Color(0xFF7C6EF6), icon: '💼'),
  'health':   CategoryMeta(label: '건강', color: Color(0xFF4ADE80), icon: '🏃'),
  'study':    CategoryMeta(label: '학습', color: Color(0xFF60A5FA), icon: '📚'),
  'personal': CategoryMeta(label: '개인', color: Color(0xFFF472B6), icon: '🌟'),
  'habit':    CategoryMeta(label: '습관', color: Color(0xFFFBBF24), icon: '⚡'),
};

const List<String> dayLabels = ['일', '월', '화', '수', '목', '금', '토'];
const List<String> dayLabelsFull = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

class LevelInfo {
  final int level;
  final String name;
  final int min;
  final int max;

  const LevelInfo({required this.level, required this.name, required this.min, required this.max});
}

const List<LevelInfo> levels = [
  LevelInfo(level: 1, name: '루키',   min: 0,    max: 100),
  LevelInfo(level: 2, name: '챌린저', min: 100,  max: 250),
  LevelInfo(level: 3, name: '탐험가', min: 250,  max: 500),
  LevelInfo(level: 4, name: '마스터', min: 500,  max: 900),
  LevelInfo(level: 5, name: '챔피언', min: 900,  max: 1500),
  LevelInfo(level: 6, name: '레전드', min: 1500, max: 9999),
];

Map<String, dynamic> getLevelInfo(int totalPoints) {
  LevelInfo current = levels.first;
  for (final l in levels) {
    if (totalPoints >= l.min) current = l;
  }
  final nextIndex = levels.indexWhere((l) => l.min > totalPoints);
  final next = nextIndex >= 0 ? levels[nextIndex] : levels.last;
  final progress = current == next
      ? 1.0
      : (totalPoints - current.min) / (next.min - current.min);
  return {'current': current, 'next': next, 'progress': progress.clamp(0.0, 1.0)};
}