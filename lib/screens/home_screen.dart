import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/task.dart';
import '../widgets/level_card.dart';
import '../widgets/add_task_modal.dart';
import 'today_tab.dart';
import 'week_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;
  int _totalPoints = 180;
  final int _streak = 7;

  final List<Task> _todayTasks = [
    Task(id: '1', title: '아침 스트레칭 20분',   time: '07:00', duration: 20, points: 30,  category: 'health'),
    Task(id: '2', title: '영어 단어 암기',        time: '08:30', duration: 30, points: 50,  category: 'study'),
    Task(id: '3', title: '프로젝트 기획서 작성',  time: '10:00', duration: 90, points: 100, category: 'work'),
    Task(id: '4', title: '점심 후 산책',          time: '13:00', duration: 15, points: 20,  category: 'health'),
    Task(id: '5', title: '코드 리뷰',             time: '14:30', duration: 60, points: 80,  category: 'work'),
    Task(id: '6', title: '독서 30분',             time: '21:00', duration: 30, points: 40,  category: 'habit'),
  ];

  final List<Task> _weeklyTasks = [
    Task(id: 'w1', title: '아침 스트레칭', time: '07:00', duration: 20, points: 30, category: 'health', days: [1,2,3,4,5], isWeekly: true),
    Task(id: 'w2', title: '영어 단어 암기', time: '08:30', duration: 30, points: 50, category: 'study',  days: [1,2,3,4,5,6], isWeekly: true),
    Task(id: 'w3', title: '주간 팀 미팅',  time: '10:00', duration: 60, points: 80, category: 'work',   days: [1], isWeekly: true),
    Task(id: 'w4', title: '헬스장',        time: '19:00', duration: 60, points: 70, category: 'health', days: [1,3,5], isWeekly: true),
    Task(id: 'w5', title: '독서 30분',     time: '21:00', duration: 30, points: 40, category: 'habit',  days: [0,1,2,3,4,5,6], isWeekly: true),
  ];

  int get _todayPoints => _todayTasks.where((t) => t.completed).fold(0, (s, t) => s + t.points);

  void _complete(Task task, Offset offset, {bool weekly = false}) {
    setState(() {
      if (weekly) {
        final i = _weeklyTasks.indexWhere((t) => t.id == task.id);
        if (i >= 0) _weeklyTasks[i] = task.copyWith(completed: true);
      } else {
        final i = _todayTasks.indexWhere((t) => t.id == task.id);
        if (i >= 0) _todayTasks[i] = task.copyWith(completed: true);
      }
      _totalPoints += task.points;
    });
    _showXP(task.points, offset);
  }

  void _uncomplete(Task task, {bool weekly = false}) {
    setState(() {
      if (weekly) {
        final i = _weeklyTasks.indexWhere((t) => t.id == task.id);
        if (i >= 0) _weeklyTasks[i] = task.copyWith(completed: false);
      } else {
        final i = _todayTasks.indexWhere((t) => t.id == task.id);
        if (i >= 0) _todayTasks[i] = task.copyWith(completed: false);
      }
      _totalPoints -= task.points;
    });
  }

  void _showXP(int points, Offset offset) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _FloatingXP(points: points, offset: offset, onDone: () => entry.remove()),
    );
    overlay.insert(entry);
  }

  void _openAddModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTaskModal(
        isWeekly: _tabIndex == 1,
        onAdd: (task) {
          setState(() {
            if (task.isWeekly) {
              _weeklyTasks.add(task);
              _weeklyTasks.sort((a, b) => a.time.compareTo(b.time));
            } else {
              _todayTasks.add(task);
              _todayTasks.sort((a, b) => a.time.compareTo(b.time));
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = '${now.month}월 ${now.day}일';

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D12),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddModal,
        backgroundColor: const Color(0xFF7C6EF6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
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
                      ),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(children: [
                        const Text('🔥', style: TextStyle(fontSize: 15)),
                        const SizedBox(width: 4),
                        Text('$_streak일 연속',
                          style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFFFBBF24))),
                      ]),
                      Text('오늘 +$_todayPoints XP',
                        style: GoogleFonts.dmMono(fontSize: 10, color: const Color(0xFF8890A8))),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Level card
              LevelCard(totalPoints: _totalPoints, todayPoints: _todayPoints),
              const SizedBox(height: 16),

              // Tab switcher
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFF13161F),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF252A3A)),
                ),
                child: Row(
                  children: [
                    _TabButton(label: '📅  오늘', active: _tabIndex == 0, onTap: () => setState(() => _tabIndex = 0)),
                    const SizedBox(width: 4),
                    _TabButton(label: '📆  주간', active: _tabIndex == 1, onTap: () => setState(() => _tabIndex = 1)),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Content
              if (_tabIndex == 0)
                TodayTab(
                  tasks: _todayTasks,
                  onComplete: (t, o) => _complete(t, o),
                  onUncomplete: (t) => _uncomplete(t),
                  onDelete: (id) => setState(() => _todayTasks.removeWhere((t) => t.id == id)),
                )
              else
                WeekTab(
                  tasks: _weeklyTasks,
                  onComplete: (t, o) => _complete(t, o, weekly: true),
                  onUncomplete: (t) => _uncomplete(t, weekly: true),
                  onDelete: (id) => setState(() => _weeklyTasks.removeWhere((t) => t.id == id)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabButton({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            gradient: active
                ? const LinearGradient(colors: [Color(0xFF7C6EF6), Color(0xFFA78BFA)])
                : null,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active
                ? [const BoxShadow(color: Color(0x667C6EF6), blurRadius: 12)]
                : [],
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 14, fontWeight: FontWeight.w700,
                color: active ? Colors.white : const Color(0xFF8890A8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingXP extends StatefulWidget {
  final int points;
  final Offset offset;
  final VoidCallback onDone;

  const _FloatingXP({required this.points, required this.offset, required this.onDone});

  @override
  State<_FloatingXP> createState() => _FloatingXPState();
}

class _FloatingXPState extends State<_FloatingXP> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this, duration: const Duration(milliseconds: 1200),
  )..forward().then((_) => widget.onDone());

  late final Animation<double> _opacity = Tween(begin: 1.0, end: 0.0)
      .animate(CurvedAnimation(parent: _ctrl, curve: const Interval(0.5, 1.0)));
  late final Animation<double> _y = Tween(begin: 0.0, end: -60.0)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Positioned(
        left: widget.offset.dx - 30,
        top: widget.offset.dy + _y.value,
        child: IgnorePointer(
          child: Opacity(
            opacity: _opacity.value,
            child: Text(
              '+${widget.points} XP',
              style: GoogleFonts.outfit(
                fontSize: 20, fontWeight: FontWeight.w800,
                color: const Color(0xFFA78BFA),
                decoration: TextDecoration.none,
                shadows: [const Shadow(color: Color(0x807C6EF6), blurRadius: 20)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}