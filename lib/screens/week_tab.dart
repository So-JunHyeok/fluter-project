import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/task.dart';
import '../constants/categories.dart';
import '../widgets/task_card.dart';

class WeekTab extends StatefulWidget {
  final List<Task> tasks;
  final void Function(Task, Offset) onComplete;
  final void Function(Task) onUncomplete;
  final void Function(String) onDelete;

  const WeekTab({super.key, required this.tasks, required this.onComplete, required this.onUncomplete, required this.onDelete});

  @override
  State<WeekTab> createState() => _WeekTabState();
}

class _WeekTabState extends State<WeekTab> {
  int? _selectedDay;

  int get _displayDay => _selectedDay ?? DateTime.now().weekday % 7;

  List<Task> tasksForDay(int d) =>
    widget.tasks.where((t) => t.days?.contains(d) ?? false).toList()
      ..sort((a, b) => a.time.compareTo(b.time));

  @override
  Widget build(BuildContext context) {
    final todayDow = DateTime.now().weekday % 7;
    final weeklyXP = widget.tasks.fold(0, (s, t) => s + t.points * (t.days?.length ?? 0));
    final activeDays = {...widget.tasks.expand((t) => t.days ?? [])}.length;
    final selectedTasks = tasksForDay(_displayDay);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Stats
        Row(children: [
          _StatTile(icon: '📋', value: '${widget.tasks.length}개', label: '주간 일정', color: const Color(0xFF60A5FA)),
          const SizedBox(width: 8),
          _StatTile(icon: '📅', value: '${activeDays}일', label: '등록 요일', color: const Color(0xFF4ADE80)),
          const SizedBox(width: 8),
          _StatTile(icon: '💎', value: '$weeklyXP', label: '주간 XP', color: const Color(0xFFA78BFA)),
        ]),
        const SizedBox(height: 14),

        // Day grid
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF13161F),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF252A3A)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('요일별 일정', style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),
              const SizedBox(height: 10),
              Row(
                children: List.generate(7, (d) {
                  final count = tasksForDay(d).length;
                  final isToday = d == todayDow;
                  final isSelected = _displayDay == d;
                  final isWeekend = d == 0 || d == 6;
                  final color = isWeekend ? const Color(0xFFF472B6) : const Color(0xFF7C6EF6);
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedDay = _selectedDay == d ? null : d),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? color.withOpacity(0.1) : const Color(0xFF1C2030),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isSelected ? color : const Color(0xFF252A3A)),
                        ),
                        child: Column(children: [
                          Text(dayLabels[d],
                            style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w700,
                              color: isSelected ? color : isWeekend ? const Color(0xFFF472B6).withOpacity(0.5) : const Color(0xFF8890A8))),
                          if (isToday)
                            Container(width: 4, height: 4, margin: const EdgeInsets.only(top: 3),
                              decoration: const BoxDecoration(color: Color(0xFFFBBF24), shape: BoxShape.circle)),
                          SizedBox(height: isToday ? 1 : 4),
                          Text(count > 0 ? '${count}개' : '',
                            style: GoogleFonts.dmMono(fontSize: 10,
                              color: isSelected ? color : const Color(0xFF4A5168))),
                        ]),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Selected day tasks
        Row(
          children: [
            Text('${dayLabelsFull[_displayDay]} 일정',
              style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFFE8EAF2))),
            if (_displayDay == todayDow) ...[
              const SizedBox(width: 8),
              Text('오늘', style: GoogleFonts.dmMono(fontSize: 11, color: const Color(0xFFFBBF24))),
            ],
            const Spacer(),
            Text('${selectedTasks.length}개', style: GoogleFonts.dmMono(fontSize: 11, color: const Color(0xFF8890A8))),
          ],
        ),
        const SizedBox(height: 10),

        if (selectedTasks.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Column(children: [
                const Text('📭', style: TextStyle(fontSize: 28)),
                const SizedBox(height: 8),
                Text('등록된 일정이 없습니다', style: GoogleFonts.outfit(fontSize: 13, color: const Color(0xFF4A5168))),
              ]),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: selectedTasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) => TaskCard(
              task: selectedTasks[i],
              onComplete: widget.onComplete,
              onUncomplete: widget.onUncomplete,
              onDelete: widget.onDelete,
            ),
          ),

        const SizedBox(height: 20),

        // All weekly tasks
        if (widget.tasks.isNotEmpty) ...[
          Text('전체 주간 일정 (${widget.tasks.length})',
            style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF4A5168), letterSpacing: 1)),
          const SizedBox(height: 10),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.tasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) => TaskCard(
              task: widget.tasks[i],
              onComplete: widget.onComplete,
              onUncomplete: widget.onUncomplete,
              onDelete: widget.onDelete,
            ),
          ),
        ],
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String icon, value, label;
  final Color color;
  const _StatTile({required this.icon, required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF13161F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF252A3A)),
      ),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 3),
        Text(value, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: color)),
        Text(label, style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),
      ]),
    ),
  );
}