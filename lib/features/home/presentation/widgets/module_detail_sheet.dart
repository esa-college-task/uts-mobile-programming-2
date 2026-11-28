import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/core/widgets/toast.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/providers/home_provider.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/category_badge.dart';

Future<void> showModuleDetailSheet(BuildContext context, String moduleId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => ModuleDetailSheet(moduleId: moduleId),
  );
}

class ModuleDetailSheet extends ConsumerStatefulWidget {
  const ModuleDetailSheet({super.key, required this.moduleId});

  final String moduleId;

  @override
  ConsumerState<ModuleDetailSheet> createState() => _ModuleDetailSheetState();
}

class _ModuleDetailSheetState extends ConsumerState<ModuleDetailSheet> {
  int? _selectedOptionIndex;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeProvider);
    final module = state.modules
        .where((m) => m.id == widget.moduleId)
        .firstOrNull;
    if (module == null) return const SizedBox.shrink();

    final answered = _selectedOptionIndex != null;
    final isCorrect = _selectedOptionIndex == module.quiz.correctIndex;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.80,
      minChildSize: 0.55,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceBorder,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        CategoryBadge(category: module.category),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${module.topicTag} · ${module.durationMinutes} menit baca',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.bodySmall(
                              fontWeight: FontWeight.w500,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: module.isFavorite
                              ? 'Hapus favorit'
                              : 'Simpan favorit',
                          onPressed: () => ref
                              .read(homeProvider.notifier)
                              .toggleFavorite(module.id),
                          constraints: const BoxConstraints(
                            minWidth: 44,
                            minHeight: 44,
                          ),
                          icon: Icon(
                            module.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: module.isFavorite
                                ? AppColors.accentRose
                                : AppColors.inkMuted,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: TextButton.styleFrom(
                            minimumSize: const Size(44, 44),
                            foregroundColor: AppColors.inkPrimary,
                            backgroundColor: AppColors.surfaceMuted,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: Text(
                            'Tutup',
                            style: AppTypography.buttonLabel(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(module.title, style: AppTypography.headline()),
                    const SizedBox(height: 14),
                    Text('Poin Kunci Materi', style: AppTypography.cardTitle()),
                    const SizedBox(height: 8),
                    ...module.notes.map(
                      (note) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 7, right: 10),
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: AppColors.accentRose,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                note,
                                style: AppTypography.bodyMedium(
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.canvas,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.surfaceBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Latihan Cepat (1 Soal)',
                            style: AppTypography.cardTitle(),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            module.quiz.question,
                            style: AppTypography.bodyMedium(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...List.generate(module.quiz.options.length, (index) {
                            final option = module.quiz.options[index];
                            final isRightOption =
                                index == module.quiz.correctIndex;
                            final isPicked = index == _selectedOptionIndex;

                            Color bg = AppColors.surface;
                            Color border = AppColors.surfaceBorder;
                            Color textColor = AppColors.inkPrimary;
                            IconData? feedbackIcon;

                            if (answered && isRightOption) {
                              bg = AppColors.successBg;
                              border = AppColors.successInk;
                              textColor = AppColors.successInk;
                              feedbackIcon = Icons.check_circle_outline_rounded;
                            } else if (answered && isPicked) {
                              bg = AppColors.errorBg;
                              border = AppColors.errorInk;
                              textColor = AppColors.errorInk;
                              feedbackIcon = Icons.highlight_off_rounded;
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: InkWell(
                                onTap: () => setState(
                                  () => _selectedOptionIndex = index,
                                ),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  constraints: const BoxConstraints(
                                    minHeight: 46,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: border,
                                      width:
                                          answered &&
                                              (isRightOption || isPicked)
                                          ? 2
                                          : 1,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          option,
                                          style: AppTypography.bodyMedium(
                                            fontWeight: FontWeight.w500,
                                            color: textColor,
                                          ),
                                        ),
                                      ),
                                      if (feedbackIcon != null) ...[
                                        const SizedBox(width: 8),
                                        Icon(
                                          feedbackIcon,
                                          size: 18,
                                          color: textColor,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          if (answered) ...[
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  isCorrect
                                      ? Icons.check_circle_rounded
                                      : Icons.info_outline_rounded,
                                  size: 16,
                                  color: isCorrect
                                      ? AppColors.successInk
                                      : AppColors.errorInk,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    '${isCorrect ? 'Tepat.' : 'Kurang tepat.'} ${module.quiz.explanation}',
                                    style: AppTypography.bodySmall(
                                      fontWeight: FontWeight.w500,
                                      color: isCorrect
                                          ? AppColors.successInk
                                          : AppColors.errorInk,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.surfaceBorder)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!module.isDone && !answered) ...[
                      Text(
                        'Pilih salah satu jawaban latihan di atas dulu.',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodySmall(
                          color: AppColors.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: (module.isDone || answered)
                            ? () {
                                final wasAlreadyDone = module.isDone;
                                final hadTodayStreak = state.todayCompleted;
                                final overlay = Overlay.of(
                                  context,
                                  rootOverlay: true,
                                );
                                ref
                                    .read(homeProvider.notifier)
                                    .completeModule(module.id);
                                Navigator.of(context).pop();
                                if (!wasAlreadyDone) {
                                  Future<void>.delayed(
                                    const Duration(milliseconds: 120),
                                    () {
                                      if (!overlay.mounted) return;
                                      showToast(
                                        overlay,
                                        position: ToastPosition.top,
                                        message: hadTodayStreak
                                            ? 'Progres modul diperbarui.'
                                            : 'Mantap! Modul selesai dan streak hari ini bertambah.',
                                        icon: hadTodayStreak
                                            ? Icons.check_circle_rounded
                                            : Icons
                                                  .local_fire_department_rounded,
                                        iconColor: hadTodayStreak
                                            ? AppColors.successInk
                                            : AppColors.accentRose,
                                        iconBg: hadTodayStreak
                                            ? AppColors.successBg
                                            : AppColors.accentSoft,
                                      );
                                    },
                                  );
                                }
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: module.isDone
                              ? AppColors.surfaceMuted
                              : AppColors.accentRose,
                          foregroundColor: module.isDone
                              ? AppColors.inkPrimary
                              : Colors.white,
                          disabledBackgroundColor: AppColors.surfaceMuted,
                          disabledForegroundColor: AppColors.inkMuted,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: Text(
                          module.isDone
                              ? 'Materi Sudah Selesai'
                              : 'Tandai Selesai',
                          style: AppTypography.buttonLabel(
                            color: module.isDone
                                ? AppColors.inkPrimary
                                : (answered
                                      ? Colors.white
                                      : AppColors.inkMuted),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
