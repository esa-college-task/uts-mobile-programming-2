import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/auth/domain/user_model.dart';
import 'package:uts_mobile_programming_2/features/home/domain/progress_stats.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.user,
    required this.stats,
    required this.weeklyDays,
  });

  final UserProfile user;
  final StudyStats stats;
  final List<DayStreakEntry> weeklyDays;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.skyBase,
                    AppColors.pinkBase,
                    AppColors.canvas,
                  ],
                  stops: [0.0, 0.50, 1.0],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TopIdentityBar(user: user, streakDays: stats.streakDays),
                const SizedBox(height: 16),
                _HeroProgressCard(stats: stats, weeklyDays: weeklyDays),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopIdentityBar extends StatelessWidget {
  const _TopIdentityBar({required this.user, required this.streakDays});

  final UserProfile user;
  final int streakDays;

  String _greetingForHour(int hour) {
    if (hour >= 5 && hour < 11) return 'Pagi';
    if (hour >= 11 && hour < 15) return 'Siang';
    if (hour >= 15 && hour < 18) return 'Sore';
    return 'Malam';
  }

  @override
  Widget build(BuildContext context) {
    final greeting =
        '${_greetingForHour(DateTime.now().hour)} ${user.name}! Udah siap belajar lagi?';

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.78),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: ClipOval(
            child: Image.asset(user.avatarPath, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jadi ASN',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.heroTitle(),
              ),
              const SizedBox(height: 2),
              Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySmall(
                  color: AppColors.inkMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.68),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.local_fire_department_rounded,
                    size: 16,
                    color: AppColors.accentRose,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$streakDays hari',
                    style: AppTypography.chipLabel(
                      color: AppColors.accentSoftText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroProgressCard extends StatelessWidget {
  const _HeroProgressCard({required this.stats, required this.weeklyDays});

  final StudyStats stats;
  final List<DayStreakEntry> weeklyDays;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.inkPrimary.withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.76),
                  Colors.white.withValues(alpha: 0.48),
                ],
              ),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.92),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: stats.todayCompleted
                                  ? AppColors.tiuBg
                                  : AppColors.accentSoft,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              stats.todayCompleted
                                  ? 'Target hari ini tercapai'
                                  : 'Selesaikan 1 quiz untuk target hari ini',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.caption(
                                fontWeight: FontWeight.w600,
                                color: stats.todayCompleted
                                    ? AppColors.tiuInk
                                    : AppColors.accentSoftText,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Progres Belajar',
                            style: AppTypography.headline(),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${stats.completedCount} dari ${stats.totalCount} materi selesai',
                            style: AppTypography.bodySmall(
                              color: AppColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              _MiniBreakdown(
                                label: 'TWK ${stats.twkDone}/${stats.twkTotal}',
                              ),
                              _MiniBreakdown(
                                label: 'TIU ${stats.tiuDone}/${stats.tiuTotal}',
                              ),
                              _MiniBreakdown(
                                label: 'TKP ${stats.tkpDone}/${stats.tkpTotal}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    _AnimatedProgressRing(
                      progress: stats.progressRatio,
                      percent: stats.progressPercent,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.58),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: weeklyDays.map((day) {
                      return Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeOut,
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: day.isActive
                                    ? AppColors.accentRose
                                    : Colors.white.withValues(alpha: 0.9),
                                border: day.isToday && !day.isActive
                                    ? Border.all(
                                        color: AppColors.accentRose,
                                        width: 2,
                                      )
                                    : null,
                              ),
                              alignment: Alignment.center,
                              child: day.isActive
                                  ? const Icon(
                                      Icons.check_rounded,
                                      size: 15,
                                      color: Colors.white,
                                    )
                                  : Text(
                                      day.shortInitial,
                                      style: AppTypography.badgeLabel(
                                        color: day.isToday
                                            ? AppColors.accentRose
                                            : AppColors.inkMuted,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              day.dayLabel,
                              style: AppTypography.caption(
                                fontWeight: day.isToday
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: day.isToday
                                    ? AppColors.inkPrimary
                                    : AppColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniBreakdown extends StatelessWidget {
  const _MiniBreakdown({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: AppTypography.caption(
          fontWeight: FontWeight.w600,
          color: AppColors.inkPrimary,
        ),
      ),
    );
  }
}

class _AnimatedProgressRing extends StatelessWidget {
  const _AnimatedProgressRing({required this.progress, required this.percent});

  final double progress;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      height: 76,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: progress.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 7,
                  strokeCap: StrokeCap.round,
                  backgroundColor: AppColors.inkPrimary.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.accentRose,
                  ),
                ),
              ),
              Text('$percent%', style: AppTypography.sectionTitle()),
            ],
          );
        },
      ),
    );
  }
}
