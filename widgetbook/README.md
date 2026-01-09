# Widgetbook for Lokio Design System

Modern, interactive component showcase using **Widgetbook** - Flutter's version of Storybook.

## ✨ Features

This Widgetbook implementation provides:

- 📱 **Comprehensive Component Showcase** - All button variants, sizes, states, and configurations
- 🎨 **Modern Material 3 Themes** - Beautiful light and dark themes with proper color schemes
- 🎯 **Interactive Demos** - Live interactive examples with state management
- 📚 **Well-Organized Categories** - Clear structure with numbered use cases
- 💎 **Beautiful UI** - Clean cards, proper spacing, and professional presentation
- 🔍 **Easy Navigation** - Search and browse components effortlessly
- 📖 **Detailed Documentation** - Each example includes descriptions and context

## 🚀 Quick Start

### Installation

1. Install dependencies:
   ```bash
   cd widgetbook
   flutter pub get
   ```

2. Run Widgetbook:
   ```bash
   # Run on Chrome (recommended for development)
   flutter run -d chrome
   
   # Or use Makefile
   make widgetbook
   ```
   
   Or run on any available device:
   ```bash
   flutter run
   ```

## 📋 Available Showcases

### Components → LokioButton

#### 01 - All Variants
- Primary buttons (main call-to-action)
- Secondary buttons (secondary actions)
- Outlined buttons (less emphasis)
- Text buttons (minimal style)

#### 02 - All Sizes
- Small (32px) - Compact for tight spaces
- Medium (40px) - Default size
- Large (48px) - Prominent buttons

#### 03 - States
- Enabled state (interactive)
- Disabled state (non-interactive)
- Loading state (with spinner)

#### 04 - With Icons
- Leading icon buttons
- Trailing icon buttons
- Both icons (leading + trailing)
- Icon-only buttons
- Icon with secondary variant

#### 05 - Interactive Demo
- Clickable button with state management
- Real-time press counter
- Loading animation
- Success feedback

#### 06 - Custom Styling
- Custom colors (background, foreground)
- Custom borders (color, width)
- Custom border radius
- Minimum width configuration

#### 07 - Expanded Buttons
- Full-width primary buttons
- Full-width secondary buttons
- Full-width outlined buttons
- Perfect for forms and layouts

#### 08 - Real World Examples
- Form actions (Submit/Cancel)
- Action buttons (Save/Delete)
- Navigation (Back/Next)
- Loading states

## 🎨 Themes

The Widgetbook includes:
- **Light Theme** - Material 3 with blue color scheme
- **Dark Theme** - Material 3 with matching dark scheme
- **System Theme** - Automatically follows system preference

## 🏗️ Structure

```
widgetbook/
├── lib/
│   └── main.dart          # Main widgetbook configuration
├── pubspec.yaml           # Dependencies
└── README.md             # This file
```

## 💡 Best Practices

This implementation follows:

- ✅ Material 3 design principles
- ✅ Proper component organization
- ✅ Clear naming conventions
- ✅ Comprehensive examples
- ✅ Modern UI patterns
- ✅ Clean code structure
- ✅ Proper theming

## 🔧 Development

### Using Makefile

```bash
# Run widgetbook
make widgetbook

# Format code
make format

# Analyze code
make lint
```

### Manual Commands

```bash
# Format code
dart format lib/

# Analyze code
flutter analyze

# Run tests (if any)
flutter test
```

## 📚 Learn More

- [Widgetbook Documentation](https://docs.widgetbook.io/)
- [Widgetbook on pub.dev](https://pub.dev/packages/widgetbook)
- [Material 3 Design](https://m3.material.io/)

## 🎯 Tips

1. **Use Chrome for Development** - Best performance and debugging tools
2. **Explore All Use Cases** - Each showcases different aspects of components
3. **Try Interactive Demo** - See real-time state changes
4. **Switch Themes** - Test components in light and dark modes
5. **Check Real World Examples** - See practical usage patterns
