import 'package:flutter/material.dart';
import '../utils/overflow_handler.dart';

enum StrictCardType { elevated, filled, outlined }

/// A Material 3 Card that enforces strict layout bounds and prevents overflows.
/// Supports top/side media, headers, content body, and action buttons.
class StrictCard extends StatelessWidget {
  final StrictCardType type;
  final Widget? media;
  final double? mediaHeight;
  final double? mediaWidth;
  final Widget? title;
  final Widget? subtitle;
  final Widget? body;
  final List<Widget>? actions;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const StrictCard({
    super.key,
    this.type = StrictCardType.elevated,
    this.media,
    this.mediaHeight = 160.0,
    this.mediaWidth,
    this.title,
    this.subtitle,
    this.body,
    this.actions,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
  });

  const StrictCard.elevated({
    super.key,
    this.media,
    this.mediaHeight = 160.0,
    this.mediaWidth,
    this.title,
    this.subtitle,
    this.body,
    this.actions,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
  }) : type = StrictCardType.elevated;

  const StrictCard.filled({
    super.key,
    this.media,
    this.mediaHeight = 160.0,
    this.mediaWidth,
    this.title,
    this.subtitle,
    this.body,
    this.actions,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
  }) : type = StrictCardType.filled;

  const StrictCard.outlined({
    super.key,
    this.media,
    this.mediaHeight = 160.0,
    this.mediaWidth,
    this.title,
    this.subtitle,
    this.body,
    this.actions,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 12.0,
  }) : type = StrictCardType.outlined;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // M3 Card styling parameters
    CardTheme getCardTheme() {
      switch (type) {
        case StrictCardType.elevated:
          return CardTheme(
            elevation: 1.0,
            color: theme.colorScheme.surfaceContainerLow,
            surfaceTintColor: theme.colorScheme.surfaceTint,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          );
        case StrictCardType.filled:
          return CardTheme(
            elevation: 0.0,
            color: theme.colorScheme.surfaceContainerHighest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          );
        case StrictCardType.outlined:
          return CardTheme(
            elevation: 0.0,
            color: theme.colorScheme.surface,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: theme.colorScheme.outlineVariant,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          );
      }
    }

    final cardTheme = getCardTheme();

    // Inside-card layout
    final Widget cardContent = StrictColumn(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Media
        if (media != null)
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius),
            ),
            child: SizedBox(
              height: mediaHeight,
              width: mediaWidth ?? double.infinity,
              child: FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                child: media!,
              ),
            ),
          ),

        // Text & Content Padding Container
        Padding(
          padding: padding,
          child: StrictColumn(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null) ...[
                DefaultTextStyle(
                  style: theme.textTheme.titleMedium!.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                  child: title!,
                ),
                const SizedBox(height: 4.0),
              ],
              if (subtitle != null) ...[
                DefaultTextStyle(
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  child: subtitle!,
                ),
                const SizedBox(height: 8.0),
              ],
              if (body != null) ...[
                DefaultTextStyle(
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                  child: body!,
                ),
                const SizedBox(height: 8.0),
              ],
              if (actions != null && actions!.isNotEmpty) ...[
                const SizedBox(height: 12.0),
                StrictRow(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions!,
                ),
              ],
            ],
          ),
        ),
      ],
    );

    return Card(
      elevation: cardTheme.elevation,
      color: cardTheme.color,
      surfaceTintColor: cardTheme.surfaceTintColor,
      shape: cardTheme.shape,
      clipBehavior: Clip.antiAlias,
      child: onTap != null
          ? InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(borderRadius),
              child: cardContent,
            )
          : cardContent,
    );
  }
}
