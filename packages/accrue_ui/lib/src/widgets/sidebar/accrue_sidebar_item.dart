import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/icons/accrue_icons.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:accrue_ui/src/widgets/app_bar/accrue_app_bar.dart';
import 'package:flutter/material.dart';

/// A single navigation item for the [AccrueSidebar].
class AccrueSidebarItem extends StatefulWidget {
  const AccrueSidebarItem({
    super.key,
    required this.item,
    this.depth = 0,
  });

  /// The navigation item data.
  final AccrueNavItem item;

  /// The depth level inside the navigation tree.
  final int depth;

  @override
  State<AccrueSidebarItem> createState() => _AccrueSidebarItemState();
}

class _AccrueSidebarItemState extends State<AccrueSidebarItem> {
  late bool _isExpanded;

  AccrueNavItem get _item => widget.item;

  bool get _isForcedExpanded => _item.isExpanded || _item.hasSelectedDescendant;

  bool get _showExpandedChildren => _item.hasChildren && _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = _isForcedExpanded;
  }

  @override
  void didUpdateWidget(covariant AccrueSidebarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    final shouldExpand = _isForcedExpanded;
    if (shouldExpand != _isExpanded) {
      _isExpanded = shouldExpand;
    }
  }

  void _toggleExpanded() {
    if (!_item.hasChildren) return;
    if (_item.hasSelectedDescendant) return;

    setState(() {
      _isExpanded = !_isExpanded;
    });
    _item.onExpandToggle?.call(_isExpanded);
  }

  void _handleTap() {
    if (_item.hasChildren && _item.onTap == null) {
      _toggleExpanded();
      return;
    }

    _item.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSelected = _item.isSelected;
    final bool isActive = isSelected || _item.hasSelectedDescendant;
    final double leftPadding = AccrueSpacing.md + (widget.depth * 16.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AccrueSpacing.xxs),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _handleTap,
              borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
              child: Container(
                padding: EdgeInsets.only(
                  left: leftPadding,
                  right: AccrueSpacing.sm,
                  top: AccrueSpacing.sm + 2,
                  bottom: AccrueSpacing.sm + 2,
                ),
                decoration: BoxDecoration(
                  color: isActive ? AccrueColors.primarySurface : null,
                  borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
                ),
                child: Row(
                  children: [
                    if (_item.icon != null) ...[
                      Icon(
                        _item.icon,
                        size: 20,
                        color: isActive
                            ? AccrueColors.primary
                            : AccrueColors.textSecondary,
                      ),
                      const SizedBox(width: AccrueSpacing.md),
                    ],
                    Expanded(
                      child: Text(
                        _item.label,
                        style: (widget.depth == 0
                                ? AccrueTypography.labelLarge
                                : AccrueTypography.labelMedium)
                            .copyWith(
                              color: isActive
                                  ? AccrueColors.primary
                                  : AccrueColors.textSecondary,
                              fontWeight: isActive
                                  ? AccrueTypography.semiBold
                                  : AccrueTypography.medium,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (_item.hasChildren)
                      InkWell(
                        onTap: _toggleExpanded,
                        borderRadius: BorderRadius.circular(
                          AccrueSpacing.radiusSm,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AccrueSpacing.xs),
                          child: Icon(
                            _showExpandedChildren
                                ? AccrueIcons.chevronDown
                                : AccrueIcons.chevronRight,
                            size: 18,
                            color: isActive
                                ? AccrueColors.primary
                                : AccrueColors.textSecondary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        ClipRect(
          child: AnimatedAlign(
            alignment: Alignment.topCenter,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            heightFactor: _showExpandedChildren ? 1 : 0,
            child: Column(
              children: _item.children
                  .map(
                    (child) => AccrueSidebarItem(
                      item: child,
                      depth: widget.depth + 1,
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
        ),
      ],
    );
  }
}
