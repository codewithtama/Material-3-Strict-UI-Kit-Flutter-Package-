import 'package:flutter/material.dart';
import '../utils/overflow_handler.dart';

/// A Material 3 compliant ListTile that guarantees zero layout overflows.
/// The text components are automatically wrapped in flexible containers,
/// ensuring that long text gracefully wraps or truncates.
class StrictListTile extends StatelessWidget {
  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry contentPadding;
  final Color? tileColor;
  final Color? selectedTileColor;
  final bool selected;
  final double borderRadius;
  final bool isThreeLine;

  const StrictListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    this.tileColor,
    this.selectedTileColor,
    this.selected = false,
    this.borderRadius = 8.0,
    this.isThreeLine = false,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // M3 ListTile tokens
    final Color effectiveTileColor = selected
        ? (selectedTileColor ?? theme.colorScheme.primaryContainer)
        : (tileColor ?? Colors.transparent);

    final Color effectiveTextColor = selected
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onSurface;

    final Color effectiveSubtitleColor = selected
        ? theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.8)
        : theme.colorScheme.onSurfaceVariant;

    // Build title and subtitle in a Column wrapped with DefaultTextStyle
    final Widget textContent = StrictColumn(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultTextStyle(
          style: theme.textTheme.bodyLarge!.copyWith(
            color: effectiveTextColor,
            fontWeight: FontWeight.w600,
          ),
          child: title is Text || title is RichText || title is StrictText
              ? title
              : StrictText(
                  title.toString(),
                  maxLines: isThreeLine ? 2 : 1,
                ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4.0),
          DefaultTextStyle(
            style: theme.textTheme.bodyMedium!.copyWith(
              color: effectiveSubtitleColor,
            ),
            child: subtitle is Text || subtitle is RichText || subtitle is StrictText
                ? subtitle!
                : StrictText(
                    subtitle.toString(),
                    maxLines: isThreeLine ? 2 : 1,
                  ),
          ),
        ],
      ],
    );

    // Row layout for leading, text content (flexible), and trailing
    final Widget tileLayout = Padding(
      padding: contentPadding,
      child: Row(
        crossAxisAlignment: isThreeLine ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[
            IconTheme.merge(
              data: IconThemeData(
                color: selected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                size: 24.0,
              ),
              child: leading!,
            ),
            const SizedBox(width: 16.0),
          ],
          Expanded(
            child: textContent,
          ),
          if (trailing != null) ...[
            const SizedBox(width: 16.0),
            IconTheme.merge(
              data: IconThemeData(
                color: selected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                size: 24.0,
              ),
              child: trailing!,
            ),
          ],
        ],
      ),
    );

    return Material(
      color: effectiveTileColor,
      borderRadius: BorderRadius.circular(borderRadius),
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(borderRadius),
        child: tileLayout,
      ),
    );
  }
}
