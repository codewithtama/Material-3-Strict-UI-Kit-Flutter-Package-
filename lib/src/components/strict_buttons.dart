import 'package:flutter/material.dart';
import '../utils/overflow_handler.dart';

enum StrictButtonType { filled, tonal, outlined, text }

/// A Material 3 compliant button that prevents layout overflow.
/// Automatically handles long button text and icon padding safely.
class StrictButton extends StatelessWidget {
  final StrictButtonType type;
  final Widget label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final FocusNode? focusNode;
  final bool autofocus;
  final Clip clipBehavior;
  final double? width;
  final double height;
  final EdgeInsetsGeometry? padding;

  const StrictButton({
    super.key,
    required this.label,
    this.type = StrictButtonType.filled,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.width,
    this.height = 40.0,
    this.padding,
  });

  const StrictButton.filled({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.width,
    this.height = 40.0,
    this.padding,
  }) : type = StrictButtonType.filled;

  const StrictButton.tonal({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.width,
    this.height = 40.0,
    this.padding,
  }) : type = StrictButtonType.tonal;

  const StrictButton.outlined({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.width,
    this.height = 40.0,
    this.padding,
  }) : type = StrictButtonType.outlined;

  const StrictButton.text({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.width,
    this.height = 40.0,
    this.padding,
  }) : type = StrictButtonType.text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // Build the inside button content safely (Row with icon and label)
    final Widget labelWidget = label is Text || label is RichText || label is StrictText
        ? label
        : StrictText(
            label.toString(),
            maxLines: 1,
            style: theme.textTheme.labelLarge,
          );

    final Widget buttonChild = StrictRow(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          IconTheme.merge(
            data: const IconThemeData(size: 18.0),
            child: icon!,
          ),
          const SizedBox(width: 8.0),
        ],
        // Wrap label to prevent overflow if the button is stretched or size is restricted
        Flexible(child: labelWidget),
      ],
    );

    // Apply M3 custom button styles and wrap inside height/width restrictions
    Widget buildButton() {
      final ButtonStyle style = ButtonStyle(
        minimumSize: WidgetStateProperty.all(Size(width ?? 64.0, height)),
        padding: padding != null ? WidgetStateProperty.all(padding!) : null,
      );

      switch (type) {
        case StrictButtonType.filled:
          if (icon != null) {
            return FilledButton.icon(
              onPressed: onPressed,
              onLongPress: onLongPress,
              focusNode: focusNode,
              autofocus: autofocus,
              clipBehavior: clipBehavior,
              style: style,
              label: labelWidget,
              icon: icon!,
            );
          }
          return FilledButton(
            onPressed: onPressed,
            onLongPress: onLongPress,
            focusNode: focusNode,
            autofocus: autofocus,
            clipBehavior: clipBehavior,
            style: style,
            child: buttonChild,
          );

        case StrictButtonType.tonal:
          if (icon != null) {
            return FilledButton.tonalIcon(
              onPressed: onPressed,
              onLongPress: onLongPress,
              focusNode: focusNode,
              autofocus: autofocus,
              clipBehavior: clipBehavior,
              style: style,
              label: labelWidget,
              icon: icon!,
            );
          }
          return FilledButton.tonal(
            onPressed: onPressed,
            onLongPress: onLongPress,
            focusNode: focusNode,
            autofocus: autofocus,
            clipBehavior: clipBehavior,
            style: style,
            child: buttonChild,
          );

        case StrictButtonType.outlined:
          if (icon != null) {
            return OutlinedButton.icon(
              onPressed: onPressed,
              onLongPress: onLongPress,
              focusNode: focusNode,
              autofocus: autofocus,
              clipBehavior: clipBehavior,
              style: style,
              label: labelWidget,
              icon: icon!,
            );
          }
          return OutlinedButton(
            onPressed: onPressed,
            onLongPress: onLongPress,
            focusNode: focusNode,
            autofocus: autofocus,
            clipBehavior: clipBehavior,
            style: style,
            child: buttonChild,
          );

        case StrictButtonType.text:
          if (icon != null) {
            return TextButton.icon(
              onPressed: onPressed,
              onLongPress: onLongPress,
              focusNode: focusNode,
              autofocus: autofocus,
              clipBehavior: clipBehavior,
              style: style,
              label: labelWidget,
              icon: icon!,
            );
          }
          return TextButton(
            onPressed: onPressed,
            onLongPress: onLongPress,
            focusNode: focusNode,
            autofocus: autofocus,
            clipBehavior: clipBehavior,
            style: style,
            child: buttonChild,
          );
      }
    }

    return SizedBox(
      width: width,
      height: height,
      child: buildButton(),
    );
  }
}

/// A Material 3 compliant Floating Action Button (FAB) that guarantees no layout overflows
/// when label is displayed (Extended FAB).
class StrictFAB extends StatelessWidget {
  final Widget child;
  final Widget? label;
  final VoidCallback? onPressed;
  final String? tooltip;
  final Object? heroTag;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final bool extended;

  const StrictFAB({
    super.key,
    required this.child,
    this.label,
    this.onPressed,
    this.tooltip,
    this.heroTag,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
  }) : extended = false;

  const StrictFAB.extended({
    super.key,
    required this.child,
    required this.label,
    this.onPressed,
    this.tooltip,
    this.heroTag,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
  }) : extended = true;

  @override
  Widget build(BuildContext context) {
    if (extended && label != null) {
      final Widget safeLabel = label is Text || label is RichText || label is StrictText
          ? label!
          : StrictText(label.toString(), maxLines: 1);

      return FloatingActionButton.extended(
        onPressed: onPressed,
        tooltip: tooltip,
        heroTag: heroTag,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        icon: child,
        label: Flexible(child: safeLabel),
      );
    }

    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      heroTag: heroTag,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      child: child,
    );
  }
}
