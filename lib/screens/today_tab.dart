import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/task.dart';
import '../constants/categories.dart';
import '../widgets/task_card.dart';

class TodayTab extends StatefulWidget {
  final List<Task> tasks;
  final void Function(Task, Offset) onComplete;
  final void Function(Task) onUncomplete;
  final void Function(String) onDelete;

  const TodayTab({super.key, required this.tasks, required this.onComplete, required this.onUncomplete, required this.onDelete});

  @override
  State<TodayTab> createState() => _TodayTabState();
}

class _TodayTabState extends State<TodayTab> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final completed = widget.tasks.where((t) => t.completed).length;
    final total = widget.tasks.length;
    final todayXP = widget.tasks.where((t) => t.completed).fold(0, (s, t) => s + t.points);
    final rate = total > 0 ? (completed / total * 100).round() : 0;

    final filtered = (_filter == 'all' ? widget.tasks : widget.tasks.where((t) => t.category == _filter).toList())
      ..sort((a, b) => a.time.compareTo(b.time));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Stats
        Row(
          children: [
            _StatTile(icon: '✅', value: '$completed/$total', label: '완료', color: const Color(0xFF4ADE80)),
            const SizedBox(width: 8),
            _StatTile(icon: '⚡', value: '+$todayXP', label: '오늘 XP', color: const Color(0xFFFBBF24)),
            const SizedBox(width: 8),
            _StatTile(icon: '📊', value: '$rate%', label: '달성률', color: const Color(0xFF7C6EF6)),
          ],
        ),
        const SizedBox(height: 14),

        // Filters
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FilterChip(label: '전체', active: _filter == 'all', color: const Color(0xFF7C6EF6), onTap: () => setState(() => _filter = 'all')),
              ...categoryMeta.entries.map((e) => Padding(
                padding: const EdgeInsets.only(left: 6),
                child: _FilterChip(
                  label: '${e.value.icon} ${e.value.label}',
                  active: _filter == e.key,
                  color: e.value.color,
                  onTap: () => setState(() => _filter = e.key),
                ),
              )),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Tasks
        if (filtered.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(children: [
                const Text('📭', style: TextStyle(fontSize: 32)),
                const SizedBox(height: 8),
                Text('일정이 없습니다', style: GoogleFonts.outfit(fontSize: 14, color: const Color(0xFF4A5168))),
              ]),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) => TaskCard(
              task: filtered[i],
              onComplete: widget.onComplete,
              onUncomplete: widget.onUncomplete,
              onDelete: widget.onDelete,
            ),
          ),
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final Color color;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.active, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: active ? color.withOpacity(0.12) : const Color(0xFF13161F),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: active ? color : const Color(0xFF252A3A)),
      ),
      child: Text(label,
        style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600,
          color: active ? color : const Color(0xFF8890A8))),
    ),
  );
}