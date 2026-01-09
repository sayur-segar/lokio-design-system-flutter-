import 'package:flutter/material.dart';
import 'button_types.dart';

/// A customizable button widget with multiple variants, sizes, and states.
///
/// Supports primary, secondary, outlined, and text variants with small,
/// medium, and large sizes. Includes loading state and icon support.
///
/// Example:
/// ```dart
/// LokioButton(
///   onPressed: () {},
///   variant: ButtonVariant.primary,
///   size: ButtonSize.medium,
///   child: Text('Click me'),
/// )
/// ```
class LokioButton extends StatelessWidget {
  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Button variant style
  final ButtonVariant variant;

  /// Button size
  final ButtonSize size;

  /// Child widget (typically Text)
  final Widget? child;

  /// Leading icon (displayed before child)
  final Widget? leadingIcon;

  /// Trailing icon (displayed after child)
  final Widget? trailingIcon;

  /// Whether button is in loading state
  final bool isLoading;

  /// Custom background color (only for primary and secondary)
  final Color? backgroundColor;

  /// Custom foreground color (text and icon color)
  final Color? foregroundColor;

  /// Custom border color (only for outlined variant)
  final Color? borderColor;

  /// Custom border width (only for outlined variant)
  final double? borderWidth;

  /// Custom border radius
  final double? borderRadius;

  /// Minimum width of the button
  final double? minWidth;

  /// Whether to expand button to fill available width
  final bool isExpanded;

  const LokioButton({
    super.key,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.child,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.minWidth,
    this.isExpanded = false,
  }) : assert(
          child != null || leadingIcon != null || trailingIcon != null,
          'Child, leadingIcon, or trailingIcon must be provided',
        );

  /// Create a primary button with default styling
  factory LokioButton.primary({
    required VoidCallback? onPressed,
    ButtonSize size = ButtonSize.medium,
    Widget? child,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isLoading = false,
    bool isExpanded = false,
  }) {
    return LokioButton(
      onPressed: onPressed,
      variant: ButtonVariant.primary,
      size: size,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
      isExpanded: isExpanded,
    );
  }

  /// Create a secondary button with default styling
  factory LokioButton.secondary({
    required VoidCallback? onPressed,
    ButtonSize size = ButtonSize.medium,
    Widget? child,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isLoading = false,
    bool isExpanded = false,
  }) {
    return LokioButton(
      onPressed: onPressed,
      variant: ButtonVariant.secondary,
      size: size,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
      isExpanded: isExpanded,
    );
  }

  /// Create an outlined button with default styling
  factory LokioButton.outlined({
    required VoidCallback? onPressed,
    ButtonSize size = ButtonSize.medium,
    Widget? child,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isLoading = false,
    bool isExpanded = false,
  }) {
    return LokioButton(
      onPressed: onPressed,
      variant: ButtonVariant.outlined,
      size: size,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
      isExpanded: isExpanded,
    );
  }

  /// Create a text button with default styling
  factory LokioButton.text({
    required VoidCallback? onPressed,
    ButtonSize size = ButtonSize.medium,
    Widget? child,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isLoading = false,
    bool isExpanded = false,
  }) {
    return LokioButton(
      onPressed: onPressed,
      variant: ButtonVariant.text,
      size: size,
      child: child,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
      isExpanded: isExpanded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null || isLoading;

    // Get colors based on variant
    final bgColor = _getBackgroundColor(theme, isDisabled);
    final fgColor = _getForegroundColor(theme, isDisabled);
    final borderColor = _getBorderColor(theme, isDisabled);

    // Get dimensions
    final height = ButtonConfig.getHeight(size);
    final horizontalPadding = ButtonConfig.getHorizontalPadding(size);
    final borderRadius = this.borderRadius ?? ButtonConfig.getBorderRadius(size);
    final iconSize = ButtonConfig.getIconSize(size);
    final fontSize = ButtonConfig.getFontSize(size);

    // Build button content
    Widget buttonContent = _buildButtonContent(
      fgColor: fgColor,
      iconSize: iconSize,
      fontSize: fontSize,
      theme: theme,
    );

    // Build button based on variant
    Widget button;
    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
        button = ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: fgColor,
            minimumSize: Size(minWidth ?? 0, height),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            elevation: isDisabled ? 0 : (variant == ButtonVariant.primary ? 2 : 1),
          ),
          child: buttonContent,
        );
        break;

      case ButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: fgColor,
            minimumSize: Size(minWidth ?? 0, height),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 0,
            ),
            side: BorderSide(
              color: borderColor,
              width: borderWidth ?? 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          child: buttonContent,
        );
        break;

      case ButtonVariant.text:
        button = TextButton(
          onPressed: isDisabled ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: fgColor,
            minimumSize: Size(minWidth ?? 0, height),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          child: buttonContent,
        );
        break;
    }

    if (isExpanded) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }

  Widget _buildButtonContent({
    required Color fgColor,
    required double iconSize,
    required double fontSize,
    required ThemeData theme,
  }) {
    if (isLoading) {
      return SizedBox(
        height: iconSize,
        width: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(fgColor),
        ),
      );
    }

    final children = <Widget>[];

    if (leadingIcon != null) {
      children.add(
        SizedBox(
          width: iconSize,
          height: iconSize,
          child: IconTheme(
            data: IconThemeData(size: iconSize, color: fgColor),
            child: leadingIcon!,
          ),
        ),
      );
      if (child != null) {
        children.add(const SizedBox(width: 8));
      }
    }

    if (child != null) {
      if (child is Text) {
        final textChild = child as Text;
        children.add(
          DefaultTextStyle(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: fgColor,
            ),
            child: textChild,
          ),
        );
      } else {
        children.add(
          DefaultTextStyle(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: fgColor,
            ),
            child: child!,
          ),
        );
      }
    }

    if (trailingIcon != null) {
      if (child != null) {
        children.add(const SizedBox(width: 8));
      }
      children.add(
        SizedBox(
          width: iconSize,
          height: iconSize,
          child: IconTheme(
            data: IconThemeData(size: iconSize, color: fgColor),
            child: trailingIcon!,
          ),
        ),
      );
    }

    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  Color _getBackgroundColor(ThemeData theme, bool isDisabled) {
    if (isDisabled) {
      return theme.colorScheme.surfaceVariant;
    }

    if (backgroundColor != null) {
      return backgroundColor!;
    }

    switch (variant) {
      case ButtonVariant.primary:
        return theme.colorScheme.primary;
      case ButtonVariant.secondary:
        return theme.colorScheme.secondary;
      case ButtonVariant.outlined:
      case ButtonVariant.text:
        return Colors.transparent;
    }
  }

  Color _getForegroundColor(ThemeData theme, bool isDisabled) {
    if (isDisabled) {
      return theme.colorScheme.onSurfaceVariant.withOpacity(0.38);
    }

    if (foregroundColor != null) {
      return foregroundColor!;
    }

    switch (variant) {
      case ButtonVariant.primary:
        return theme.colorScheme.onPrimary;
      case ButtonVariant.secondary:
        return theme.colorScheme.onSecondary;
      case ButtonVariant.outlined:
        return theme.colorScheme.primary;
      case ButtonVariant.text:
        return theme.colorScheme.primary;
    }
  }

  Color _getBorderColor(ThemeData theme, bool isDisabled) {
    if (isDisabled) {
      return theme.colorScheme.onSurfaceVariant.withOpacity(0.12);
    }

    if (borderColor != null) {
      return borderColor!;
    }

    return theme.colorScheme.outline;
  }
}

