import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/task.dart';
import '../constants/categories.dart';

class AddTaskModal extends StatefulWidget {
  final bool isWeekly;
  final void Function(Task) onAdd;

  const AddTaskModal({super.key, required this.onAdd, this.isWeekly = false});

  @override
  State<AddTaskModal> createState() => _AddTaskModalState();
}

class _AddTaskModalState extends State<AddTaskModal> {
  final _titleCtrl = TextEditingController();
  String _time = '09:00';
  int _duration = 30;
  int _points = 50;
  String _category = 'work';
  List<int> _days = [1, 2, 3, 4, 5];

  void _toggleDay(int d) {
    setState(() {
      if (_days.contains(d)) {
        _days = _days.where((x) => x != d).toList();
      } else {
        _days = [..._days, d]..sort();
      }
    });
  }

  void _submit() {
    if (_titleCtrl.text.trim().isEmpty) return;
    if (widget.isWeekly && _days.isEmpty) return;
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      time: _time,
      duration: _duration,
      points: _points,
      category: _category,
      days: widget.isWeekly ? _days : null,
      isWeekly: widget.isWeekly,
    );
    widget.onAdd(task);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
        color: Color(0xFF13161F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: Color(0xFF252A3A))),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: const Color(0xFF252A3A), borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.isWeekly ? '주간 일정 등록' : '오늘 일정 추가',
              style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFFE8EAF2))),
            const SizedBox(height: 16),

            // Title
            _inputField(
              child: TextField(
                controller: _titleCtrl,
                style: const TextStyle(color: Color(0xFFE8EAF2)),
                decoration: InputDecoration(
                  hintText: '할 일을 입력하세요',
                  hintStyle: const TextStyle(color: Color(0xFF4A5168)),
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _submit(),
              ),
            ),
            const SizedBox(height: 12),

            // Day picker (weekly only)
            if (widget.isWeekly) ...[
              _label('반복 요일'),
              const SizedBox(height: 8),
              Row(
                children: List.generate(7, (d) {
                  final active = _days.contains(d);
                  final isWeekend = d == 0 || d == 6;
                  final color = isWeekend ? const Color(0xFFF472B6) : const Color(0xFF7C6EF6);
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _toggleDay(d),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        height: 38,
                        decoration: BoxDecoration(
                          color: active ? color.withOpacity(0.12) : const Color(0xFF1C2030),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: active ? color : const Color(0xFF252A3A)),
                        ),
                        child: Center(
                          child: Text(dayLabels[d],
                            style: GoogleFonts.outfit(
                              fontSize: 13, fontWeight: FontWeight.w700,
                              color: active ? color : const Color(0xFF4A5168),
                            )),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
            ],

            // Time + Duration
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('시간'),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () async {
                          final parts = _time.split(':');
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1])),
                            builder: (ctx, child) => Theme(
                              data: ThemeData.dark(),
                              child: child!,
                            ),
                          );
                          if (picked != null) {
                            setState(() {
                              _time = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                            });
                          }
                        },
                        child: _inputField(
                          child: Text(_time,
                            style: GoogleFonts.dmMono(fontSize: 14, color: const Color(0xFFE8EAF2))),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('소요시간(분)'),
                      const SizedBox(height: 6),
                      _inputField(
                        child: TextFormField(
                          initialValue: '$_duration',
                          keyboardType: TextInputType.number,
                          style: GoogleFonts.dmMono(fontSize: 14, color: const Color(0xFFE8EAF2)),
                          decoration: const InputDecoration(border: InputBorder.none),
                          onChanged: (v) => setState(() => _duration = int.tryParse(v) ?? _duration),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Category
            _label('카테고리'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6, runSpacing: 6,
              children: categoryMeta.entries.map((e) {
                final active = _category == e.key;
                return GestureDetector(
                  onTap: () => setState(() => _category = e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: active ? e.value.bg : const Color(0xFF1C2030),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: active ? e.value.color : const Color(0xFF252A3A)),
                    ),
                    child: Text('${e.value.icon} ${e.value.label}',
                      style: GoogleFonts.outfit(
                        fontSize: 12, fontWeight: FontWeight.w600,
                        color: active ? e.value.color : const Color(0xFF8890A8),
                      )),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),

            // Points slider
            _label('포인트: $_points XP'),
            Slider(
              value: _points.toDouble(),
              min: 10, max: 200, divisions: 19,
              activeColor: const Color(0xFF7C6EF6),
              inactiveColor: const Color(0xFF1C2030),
              onChanged: (v) => setState(() => _points = v.round()),
            ),
            const SizedBox(height: 14),

            // Submit
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: _submit,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: (_titleCtrl.text.trim().isNotEmpty)
                        ? const LinearGradient(colors: [Color(0xFF7C6EF6), Color(0xFFA78BFA)])
                        : null,
                    color: (_titleCtrl.text.trim().isEmpty) ? const Color(0xFF1C2030) : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      widget.isWeekly ? '주간 일정 등록하기' : '일정 추가하기',
                      style: GoogleFonts.outfit(
                        fontSize: 15, fontWeight: FontWeight.w700,
                        color: _titleCtrl.text.trim().isNotEmpty ? Colors.white : const Color(0xFF4A5168),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Text(text,
    style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8)));

  Widget _inputField({required Widget child}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xFF1C2030),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFF252A3A)),
    ),
    child: child,
  );
}