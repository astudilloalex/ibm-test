import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/company_status_badge.dart';

/// Top section of a company card.
///
/// Displays a colored background strip with a [CircleAvatar] showing
/// company initials, and a [CompanyStatusBadge] positioned at top-right.
class CompanyCardHeader extends StatelessWidget {
  const CompanyCardHeader({
    super.key,
    required this.tradename,
    required this.isActive,
  });

  final String tradename;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75.0,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AccrueColors.primarySurface, AccrueColors.infoLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Initials circle
          Align(
            child: CircleAvatar(
              radius: 24.0,
              backgroundColor: AccrueColors.surface,
              child: Text(
                _getInitials(tradename),
                style: AccrueTypography.titleLarge.copyWith(
                  color: AccrueColors.primary,
                  fontWeight: AccrueTypography.bold,
                ),
              ),
            ),
          ),
          // Status badge
          Positioned(
            top: AccrueSpacing.sm,
            right: AccrueSpacing.sm,
            child: CompanyStatusBadge(isActive: isActive),
          ),
        ],
      ),
    );
  }

  String _getInitials(String name) {
    final List<String> parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) {
      return parts[0].length >= 2
          ? parts[0].substring(0, 2).toUpperCase()
          : parts[0].toUpperCase();
    }
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}
