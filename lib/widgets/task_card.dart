import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/task.dart';
import '../constants/categories.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final void Function(Task, Offset) onComplete;
  final void Function(Task) onUncomplete;
  final void Function(String)? onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onComplete,
    required this.onUncomplete,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final meta = categoryMeta[task.category]!;

    return AnimatedOpacity(
      opacity: task.completed ? 0.5 : 1.0,
      duration: const Duration(milliseconds: 300),

      child: Container(
        decoration: BoxDecoration(
          color: task.completed
              ? const Color(0xFF10121A)
              : const Color(0xFF13161F),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: task.completed
                ? const Color(0xFF1C2030)
                : const Color(0xFF252A3A),
          ),
        ),

        child: Stack(
          children: [
            // 왼쪽 색상 바
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: task.completed
                      ? const Color(0xFF252A3A)
                      : meta.color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
              ),
            ),

            // 실제 카드 내용
            Padding(
              padding: const EdgeInsets.fromLTRB(
                17,
                10,
                14,
                10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 시간
                  SizedBox(
                    width: 44,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          task.time,
                          maxLines: 1,
                          style: GoogleFonts.dmMono(
                            fontSize: 12,
                            height: 1.0,
                            fontWeight: FontWeight.w500,
                            color: task.completed
                                ? const Color(0xFF4A5168)
                                : const Color(0xFF8890A8),
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          '${task.duration}분',
                          maxLines: 1,
                          style: GoogleFonts.dmMono(
                            fontSize: 10,
                            height: 1.0,
                            color: const Color(0xFF4A5168),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 구분선
                  Container(
                    width: 1,
                    height: 32,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    color: const Color(0xFF252A3A),
                  ),

                  // 일정 정보
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            height: 1.0,
                            fontWeight: FontWeight.w600,
                            color: task.completed
                                ? const Color(0xFF4A5168)
                                : const Color(0xFFE8EAF2),
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Row(
                          children: [
                            // 카테고리
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: task.completed
                                    ? const Color(0xFF1C2030)
                                    : meta.bg,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                '${meta.icon} ${meta.label}',
                                maxLines: 1,
                                style: GoogleFonts.outfit(
                                  fontSize: 10,
                                  height: 1.0,
                                  fontWeight: FontWeight.w600,
                                  color: task.completed
                                      ? const Color(0xFF4A5168)
                                      : meta.color,
                                ),
                              ),
                            ),

                            const SizedBox(width: 6),

                            // XP
                            Text(
                              '+${task.points} XP',
                              maxLines: 1,
                              style: GoogleFonts.dmMono(
                                fontSize: 10,
                                height: 1.0,
                                color: task.completed
                                    ? const Color(0xFF4A5168)
                                    : const Color(0xFFA78BFA),
                              ),
                            ),

                            // 반복 요일
                            if (task.isWeekly &&
                                task.days != null &&
                                task.days!.isNotEmpty) ...[
                              const SizedBox(width: 6),

                              Expanded(
                                child: Text(
                                  task.days!
                                      .map((d) => dayLabels[d])
                                      .join('·'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.dmMono(
                                    fontSize: 10,
                                    height: 1.0,
                                    color: const Color(0xFF4A5168),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  // 삭제 버튼
                  if (onDelete != null)
                    GestureDetector(
                      onTap: () => onDelete!(task.id),
                      child: Container(
                        width: 28,
                        height: 28,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF252A3A),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            '✕',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF4A5168),
                            ),
                          ),
                        ),
                      ),
                    ),

                  // 완료 버튼
                  GestureDetector(
                    onTapUp: (details) {
                      if (task.completed) {
                        onUncomplete(task);
                      } else {
                        final renderObject = context.findRenderObject();

                        if (renderObject is RenderBox) {
                          final offset =
                              renderObject.localToGlobal(Offset.zero);

                          onComplete(task, offset);
                        }
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: task.completed
                              ? meta.color.withOpacity(0.5)
                              : meta.color.withOpacity(0.6),
                          width: 2,
                        ),
                        color: task.completed
                            ? meta.bg
                            : Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          task.completed ? '✓' : '○',
                          style: TextStyle(
                            fontSize: 15,
                            color: task.completed
                                ? meta.color
                                : meta.color.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}