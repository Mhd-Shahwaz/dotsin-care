import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';

/// A lightweight menu entry describing an organ row in the dropdown.
class OrganMenuItem {
  const OrganMenuItem(this.id, this.label, {this.enabled = true});
  final String id;
  final String label;
  final bool enabled;
}

/// The "Organ Metrics" dropdown panel (Figma: the dark floating list).
///
/// Animates open with a fade + scale anchored to the top-right, dims the
/// background, and reports organ taps. "Blood Metrics" / "Hormone" are shown as
/// section switches to match the design.
class OrganMetricsMenu extends StatelessWidget {
  const OrganMetricsMenu({
    super.key,
    required this.open,
    required this.selectedId,
    required this.onClose,
    required this.onSelectOrgan,
  });

  final bool open;
  final String selectedId;
  final VoidCallback onClose;
  final ValueChanged<String> onSelectOrgan;

  static const List<OrganMenuItem> items = <OrganMenuItem>[
    OrganMenuItem('heart', 'Heart'),
    OrganMenuItem('lungs', 'Lungs'),
    OrganMenuItem('kidneys', 'kidneys', enabled: false),
    OrganMenuItem('brain', 'Brain', enabled: false),
    OrganMenuItem('bones', 'Bones', enabled: false),
    OrganMenuItem('stomach', 'Stomach', enabled: false),
    OrganMenuItem('intestine', 'Intestine', enabled: false),
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !open,
      child: AnimatedOpacity(
        duration: Motion.fast,
        opacity: open ? 1 : 0,
        child: Stack(
          children: <Widget>[
            // Scrim.
            Positioned.fill(
              child: GestureDetector(
                onTap: onClose,
                child: ColoredBox(color: Colors.black.withValues(alpha: 0.55)),
              ),
            ),
            Positioned(
              top: 8,
              right: Insets.lg,
              child: AnimatedScale(
                duration: Motion.medium,
                curve: Curves.easeOutBack,
                alignment: Alignment.topRight,
                scale: open ? 1 : 0.85,
                child: _panel(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _panel(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.symmetric(horizontal: Insets.md, vertical: Insets.lg),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1D20).withValues(alpha: 0.98),
        borderRadius: Corners.brLg,
        border: Border.all(color: AppColors.hairlineStrong),
        boxShadow: <BoxShadow>[
          BoxShadow(color: Colors.black.withValues(alpha: 0.6), blurRadius: 30, spreadRadius: 4),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
            child: Row(
              children: <Widget>[
                Text('Organ Metrics', style: AppTypography.tag.copyWith(fontSize: 17, letterSpacing: 0.4)),
                const Spacer(),
                GestureDetector(
                  onTap: onClose,
                  child: const Icon(Icons.expand_less_rounded, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: Insets.md),
          for (final OrganMenuItem item in items) _row(context, item),
          const SizedBox(height: Insets.md),
          _sectionSwitch('Blood Metrics'),
          const SizedBox(height: Insets.sm),
          _sectionSwitch('Hormone'),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, OrganMenuItem item) {
    final bool selected = item.id == selectedId;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: Corners.brPill,
        onTap: () => onSelectOrgan(item.id),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: Insets.sm, vertical: Insets.sm),
          decoration: BoxDecoration(
            borderRadius: Corners.brPill,
            color: selected ? Colors.black.withValues(alpha: 0.55) : Colors.transparent,
            border: selected ? Border.all(color: AppColors.hairline) : null,
          ),
          child: Row(
            children: <Widget>[
              Opacity(
                opacity: item.enabled ? 1 : 0.5,
                child: Image.asset(AppAssets.iconFor(item.id), width: 30, height: 30),
              ),
              const SizedBox(width: Insets.md),
              Text(
                item.label,
                style: AppTypography.titleSm.copyWith(
                  fontSize: selected ? 18 : 15,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: item.enabled ? AppColors.textPrimary : AppColors.textMuted,
                ),
              ),
              const Spacer(),
              if (!item.enabled)
                Text('soon', style: AppTypography.chip.copyWith(color: AppColors.textFaint)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionSwitch(String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        borderRadius: Corners.brMd,
        color: Colors.black.withValues(alpha: 0.45),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Center(
        child: Text(label, style: AppTypography.tag.copyWith(fontSize: 16, letterSpacing: 0.4)),
      ),
    );
  }
}
