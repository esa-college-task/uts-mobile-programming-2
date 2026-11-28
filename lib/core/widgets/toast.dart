import 'dart:async';

import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';

enum ToastPosition { top, bottom }

OverlayEntry? _activeToastEntry;

void showToast(
  OverlayState overlay, {
  required String message,
  ToastPosition position = ToastPosition.top,
  IconData icon = Icons.check_circle_rounded,
  Color iconColor = AppColors.successInk,
  Color iconBg = AppColors.successBg,
  Duration duration = const Duration(seconds: 3),
}) {
  if (_activeToastEntry?.mounted ?? false) {
    _activeToastEntry?.remove();
  }
  _activeToastEntry = null;

  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _ToastOverlay(
      message: message,
      position: position,
      icon: icon,
      iconColor: iconColor,
      iconBg: iconBg,
      duration: duration,
      onRemove: () {
        if (_activeToastEntry == entry) {
          _activeToastEntry = null;
        }
        if (entry.mounted) {
          entry.remove();
        }
      },
    ),
  );

  _activeToastEntry = entry;
  overlay.insert(entry);
}

class _ToastOverlay extends StatefulWidget {
  const _ToastOverlay({
    required this.message,
    required this.position,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.duration,
    required this.onRemove,
  });

  final String message;
  final ToastPosition position;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final Duration duration;
  final VoidCallback onRemove;

  @override
  State<_ToastOverlay> createState() => _ToastOverlayState();
}

class _ToastOverlayState extends State<_ToastOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _timer;
  bool _dismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
      reverseDuration: const Duration(milliseconds: 220),
    );
    final beginOffset = widget.position == ToastPosition.top
        ? const Offset(0, -1.2)
        : const Offset(0, 1.2);
    _slideAnimation = Tween<Offset>(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
    _timer = Timer(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (_dismissing || !mounted) return;
    _dismissing = true;
    _timer?.cancel();
    await _controller.reverse();
    if (mounted) {
      widget.onRemove();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final isTop = widget.position == ToastPosition.top;

    return Positioned(
      top: isTop ? padding.top + 12 : null,
      bottom: isTop ? null : padding.bottom + 16,
      left: 16,
      right: 16,
      child: Material(
        type: MaterialType.transparency,
        child: SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: GestureDetector(
                onTap: _dismiss,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.surfaceBorder),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.inkPrimary.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: widget.iconBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          widget.icon,
                          size: 18,
                          color: widget.iconColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.message,
                          style: AppTypography.bodyMedium(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
