/// Button variants for different use cases
enum ButtonVariant {
  /// Primary button - main call-to-action
  primary,

  /// Secondary button - secondary actions
  secondary,

  /// Outlined button - outlined style
  outlined,

  /// Text button - minimal style
  text,
}

/// Button sizes
enum ButtonSize {
  /// Small button - 32px height
  small,

  /// Medium button - 40px height (default)
  medium,

  /// Large button - 48px height
  large,
}

/// Configuration helper for button styling
class ButtonConfig {
  /// Get height based on button size
  static double getHeight(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return 32.0;
      case ButtonSize.medium:
        return 40.0;
      case ButtonSize.large:
        return 48.0;
    }
  }

  /// Get horizontal padding based on button size
  static double getHorizontalPadding(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return 12.0;
      case ButtonSize.medium:
        return 16.0;
      case ButtonSize.large:
        return 24.0;
    }
  }

  /// Get icon size based on button size
  static double getIconSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return 16.0;
      case ButtonSize.medium:
        return 20.0;
      case ButtonSize.large:
        return 24.0;
    }
  }

  /// Get font size based on button size
  static double getFontSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return 14.0;
      case ButtonSize.medium:
        return 16.0;
      case ButtonSize.large:
        return 18.0;
    }
  }

  /// Get border radius based on button size
  static double getBorderRadius(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return 6.0;
      case ButtonSize.medium:
        return 8.0;
      case ButtonSize.large:
        return 10.0;
    }
  }
}

