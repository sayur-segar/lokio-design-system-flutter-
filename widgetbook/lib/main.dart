import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:lokio_design_system/lokio_design_system.dart';

void main() {
  runApp(const WidgetbookApp());
}

/// Main Widgetbook App - Interactive component showcase for Lokio Design System
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        _buildButtonsCategory(),
      ],
      appBuilder: _buildApp,
    );
  }

  Widget _buildApp(BuildContext context, Widget child) {
    return MaterialApp(
      title: 'Lokio Design System',
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: ThemeMode.system,
      home: child,
    );
  }

  WidgetbookCategory _buildButtonsCategory() {
    return WidgetbookCategory(
      name: 'Components',
      children: [
        WidgetbookComponent(
          name: 'Button',
          useCases: [
            // Variants Showcase
            WidgetbookUseCase(
              name: '01 - All Variants',
              builder: (context) => const _ButtonVariantsShowcase(),
            ),

            // Sizes Showcase
            WidgetbookUseCase(
              name: '02 - All Sizes',
              builder: (context) => const _ButtonSizesShowcase(),
            ),

            // States Showcase
            WidgetbookUseCase(
              name: '03 - States',
              builder: (context) => const _ButtonStatesShowcase(),
            ),

            // Icons Showcase
            WidgetbookUseCase(
              name: '04 - With Icons',
              builder: (context) => const _ButtonIconsShowcase(),
            ),

            // Interactive Demo
            WidgetbookUseCase(
              name: '05 - Interactive Demo',
              builder: (context) => _InteractiveButtonDemo(),
            ),

            // Expanded & Full Width
            WidgetbookUseCase(
              name: '07 - Expanded Buttons',
              builder: (context) => const _ButtonExpandedShowcase(),
            ),

            // Grid Showcase
            WidgetbookUseCase(
              name: '08 - Complete Grid',
              builder: (context) => const _ButtonGridShowcase(),
            ),

            // Real World Examples
            WidgetbookUseCase(
              name: '09 - Real World Examples',
              builder: (context) => const _RealWorldExamples(),
            ),
          ],
        ),
      ],
    );
  }

  // Modern Light Theme with Material 3
  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2196F3), // Blue
      brightness: Brightness.light,
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );

  // Modern Dark Theme with Material 3
  static final ThemeData _darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2196F3), // Blue
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}

/// Showcase all button variants
class _ButtonVariantsShowcase extends StatelessWidget {
  const _ButtonVariantsShowcase();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Button Variants',
      description: 'Four distinct button styles for different use cases',
      children: [
        _VariantCard(
          title: 'Primary',
          description: 'Main call-to-action buttons',
          child: LokioButton.primary(
            onPressed: () {},
            child: const Text('Primary Button'),
          ),
        ),
        const SizedBox(height: 24),
        _VariantCard(
          title: 'Secondary',
          description: 'Secondary actions',
          child: LokioButton.secondary(
            onPressed: () {},
            child: const Text('Secondary Button'),
          ),
        ),
        const SizedBox(height: 24),
        _VariantCard(
          title: 'Outline',
          description: 'Outline style for less emphasis',
          child: LokioButton.outline(
            onPressed: () {},
            child: const Text('Outline Button'),
          ),
        ),
        const SizedBox(height: 24),
        _VariantCard(
          title: 'Text',
          description: 'Minimal text button',
          child: LokioButton.text(
            onPressed: () {},
            child: const Text('Text Button'),
          ),
        ),
        const SizedBox(height: 24),
        _VariantCard(
          title: 'Icon',
          description: 'Icon-only button',
          child: LokioButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.favorite),
          ),
        ),
      ],
    );
  }
}

/// Showcase all button sizes
class _ButtonSizesShowcase extends StatelessWidget {
  const _ButtonSizesShowcase();

  @override
  Widget build(BuildContext context) {
    return const _ShowcaseLayout(
      title: 'Button Sizes',
      description: 'Five size options for different contexts',
      children: [
        _SizeCard(
          size: ButtonSize.tiny,
          height: 24,
          description: 'Tiny buttons for compact spaces',
        ),
        SizedBox(height: 24),
        _SizeCard(
          size: ButtonSize.small,
          height: 32,
          description: 'Small buttons for tight spaces',
        ),
        SizedBox(height: 24),
        _SizeCard(
          size: ButtonSize.medium,
          height: 40,
          description: 'Default size for most use cases',
        ),
        SizedBox(height: 24),
        _SizeCard(
          size: ButtonSize.large,
          height: 48,
          description: 'Large buttons for prominent actions',
        ),
        SizedBox(height: 24),
        _SizeCard(
          size: ButtonSize.giant,
          height: 56,
          description: 'Giant buttons for maximum visibility',
        ),
      ],
    );
  }
}

/// Showcase button states
class _ButtonStatesShowcase extends StatelessWidget {
  const _ButtonStatesShowcase();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Button States',
      description: 'Different states a button can be in',
      children: [
        _StateCard(
          title: 'Enabled',
          description: 'Default interactive state',
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.primary,
            child: const Text('Enabled Button'),
          ),
        ),
        const SizedBox(height: 24),
        _StateCard(
          title: 'Disabled',
          description: 'Non-interactive state',
          child: LokioButton(
            onPressed: null,
            variant: ButtonVariant.primary,
            child: const Text('Disabled Button'),
          ),
        ),
        const SizedBox(height: 24),
        _StateCard(
          title: 'Loading',
          description: 'Loading state with spinner',
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.primary,
            isLoading: true,
            child: const Text('Loading Button'),
          ),
        ),
      ],
    );
  }
}

/// Showcase buttons with icons
class _ButtonIconsShowcase extends StatelessWidget {
  const _ButtonIconsShowcase();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Buttons with Icons',
      description: 'Various icon configurations',
      children: [
        _IconCard(
          title: 'Leading Icon',
          icon: Icons.add,
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.primary,
            leadingIcon: const Icon(Icons.add),
            child: const Text('Add Item'),
          ),
        ),
        const SizedBox(height: 24),
        _IconCard(
          title: 'Trailing Icon',
          icon: Icons.arrow_forward,
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.primary,
            trailingIcon: const Icon(Icons.arrow_forward),
            child: const Text('Continue'),
          ),
        ),
        const SizedBox(height: 24),
        _IconCard(
          title: 'Both Icons',
          icon: Icons.download,
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.outline,
            leadingIcon: const Icon(Icons.download),
            trailingIcon: const Icon(Icons.arrow_downward),
            child: const Text('Download File'),
          ),
        ),
        const SizedBox(height: 24),
        _IconCard(
          title: 'Icon Only',
          icon: Icons.favorite,
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.primary,
            leadingIcon: const Icon(Icons.favorite),
          ),
        ),
        const SizedBox(height: 24),
        _IconCard(
          title: 'Icon with Text (Secondary)',
          icon: Icons.share,
          child: LokioButton(
            onPressed: () {},
            variant: ButtonVariant.secondary,
            leadingIcon: const Icon(Icons.share),
            child: const Text('Share'),
          ),
        ),
      ],
    );
  }
}

/// Interactive button demo
class _InteractiveButtonDemo extends StatefulWidget {
  @override
  State<_InteractiveButtonDemo> createState() => _InteractiveButtonDemoState();
}

class _InteractiveButtonDemoState extends State<_InteractiveButtonDemo> {
  bool _isLoading = false;
  int _pressCount = 0;
  bool _isSuccess = false;

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Interactive Demo',
      description: 'Click the button to see it in action',
      children: [
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Try it out!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                LokioButton(
                  onPressed: _handleButtonPress,
                  variant: ButtonVariant.primary,
                  isLoading: _isLoading,
                  isExpanded: true,
                  child: Text(_isSuccess ? 'Success!' : 'Click Me'),
                ),
                if (_pressCount > 0 || _isSuccess) ...[
                  const SizedBox(height: 24),
                  _buildStats(),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stats',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.touch_app,
              size: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Text(
              'Pressed: $_pressCount ${_pressCount == 1 ? 'time' : 'times'}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        if (_isSuccess) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.check_circle,
                size: 16,
                color: Colors.green,
              ),
              const SizedBox(width: 8),
              Text(
                'Status: Success',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  void _handleButtonPress() {
    setState(() {
      _isLoading = true;
      _pressCount++;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isSuccess = true;
        });

        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            setState(() {
              _isSuccess = false;
            });
          }
        });
      }
    });
  }
}

/// Showcase expanded/full-width buttons
class _ButtonExpandedShowcase extends StatelessWidget {
  const _ButtonExpandedShowcase();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Expanded Buttons',
      description: 'Full-width buttons for forms and layouts',
      children: [
        _ExpandedCard(
          title: 'Primary',
          description: 'Full-width primary button',
          child: LokioButton.primary(
            onPressed: () {},
            isExpanded: true,
            child: const Text('Primary Button'),
          ),
        ),
        const SizedBox(height: 24),
        _ExpandedCard(
          title: 'Secondary',
          description: 'Full-width secondary button',
          child: LokioButton.secondary(
            onPressed: () {},
            isExpanded: true,
            child: const Text('Secondary Button'),
          ),
        ),
        const SizedBox(height: 24),
        _ExpandedCard(
          title: 'Outlined',
          description: 'Full-width outlined button',
          child: LokioButton.outline(
            onPressed: () {},
            isExpanded: true,
            child: const Text('Outlined Button'),
          ),
        ),
        const SizedBox(height: 24),
        _ExpandedCard(
          title: 'Text',
          description: 'Full-width text button',
          child: LokioButton.text(
            onPressed: () {},
            isExpanded: true,
            child: const Text('Text Button'),
          ),
        ),
      ],
    );
  }
}

/// Complete grid showcase - all sizes × variants
class _ButtonGridShowcase extends StatelessWidget {
  const _ButtonGridShowcase();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Complete Grid',
      description: 'All button combinations: 5 sizes × 5 variants',
      children: [
        _GridSection(
          title: 'Primary Buttons',
          variant: ButtonVariant.primary,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Secondary Buttons',
          variant: ButtonVariant.secondary,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Outline Buttons',
          variant: ButtonVariant.outline,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Text Buttons',
          variant: ButtonVariant.text,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Icon Buttons',
          variant: ButtonVariant.icon,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Disabled Buttons',
          variant: ButtonVariant.primary,
          disabled: true,
        ),
        const SizedBox(height: 32),
        _GridSection(
          title: 'Loading Buttons',
          variant: ButtonVariant.primary,
          loading: true,
        ),
      ],
    );
  }
}

class _GridSection extends StatelessWidget {
  final String title;
  final ButtonVariant variant;
  final bool disabled;
  final bool loading;

  const _GridSection({
    required this.title,
    required this.variant,
    this.disabled = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: ButtonSize.values.map((size) {
            return _GridButton(
              variant: variant,
              size: size,
              disabled: disabled,
              loading: loading,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _GridButton extends StatelessWidget {
  final ButtonVariant variant;
  final ButtonSize size;
  final bool disabled;
  final bool loading;

  const _GridButton({
    required this.variant,
    required this.size,
    this.disabled = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget button;
    
    switch (variant) {
      case ButtonVariant.primary:
        button = LokioButton.primary(
          onPressed: disabled || loading ? null : () {},
          size: size,
          isLoading: loading,
          leadingIcon: const Icon(Icons.arrow_back),
          trailingIcon: const Icon(Icons.arrow_forward),
          child: const Text('Button'),
        );
        break;
      case ButtonVariant.secondary:
        button = LokioButton.secondary(
          onPressed: disabled || loading ? null : () {},
          size: size,
          isLoading: loading,
          leadingIcon: const Icon(Icons.arrow_back),
          trailingIcon: const Icon(Icons.arrow_forward),
          child: const Text('Button'),
        );
        break;
      case ButtonVariant.outline:
        button = LokioButton.outline(
          onPressed: disabled || loading ? null : () {},
          size: size,
          isLoading: loading,
          leadingIcon: const Icon(Icons.arrow_back),
          trailingIcon: const Icon(Icons.arrow_forward),
          child: const Text('Button'),
        );
        break;
      case ButtonVariant.text:
        button = LokioButton.text(
          onPressed: disabled || loading ? null : () {},
          size: size,
          isLoading: loading,
          leadingIcon: const Icon(Icons.arrow_back),
          trailingIcon: const Icon(Icons.arrow_forward),
          child: const Text('Button'),
        );
        break;
      case ButtonVariant.icon:
        button = LokioButton.icon(
          onPressed: disabled || loading ? null : () {},
          size: size,
          isLoading: loading,
          icon: const Icon(Icons.arrow_upward),
        );
        break;
    }

    return Column(
      children: [
        button,
        const SizedBox(height: 8),
        Text(
          size.name,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Real-world usage examples
class _RealWorldExamples extends StatelessWidget {
  const _RealWorldExamples();

  @override
  Widget build(BuildContext context) {
    return _ShowcaseLayout(
      title: 'Real World Examples',
      description: 'Common patterns and use cases',
      children: [
        _ExampleCard(
          title: 'Form Actions',
          child: Column(
            children: [
              LokioButton.primary(
                onPressed: () {},
                isExpanded: true,
                child: const Text('Submit Form'),
              ),
              const SizedBox(height: 12),
              LokioButton.outline(
                onPressed: () {},
                isExpanded: true,
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _ExampleCard(
          title: 'Action Buttons',
          child: Row(
            children: [
              Expanded(
                child: LokioButton(
                  onPressed: () {},
                  variant: ButtonVariant.primary,
                  leadingIcon: const Icon(Icons.save),
                  child: const Text('Save'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LokioButton(
                  onPressed: () {},
                  variant: ButtonVariant.outline,
                  leadingIcon: const Icon(Icons.delete),
                  child: const Text('Delete'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _ExampleCard(
          title: 'Navigation',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              LokioButton.text(
                onPressed: () {},
                child: const Text('Back'),
              ),
              LokioButton.primary(
                onPressed: () {},
                trailingIcon: const Icon(Icons.arrow_forward),
                child: const Text('Next'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _ExampleCard(
          title: 'Loading State',
          child: LokioButton.primary(
            onPressed: () {},
            isLoading: true,
            isExpanded: true,
            child: const Text('Processing...'),
          ),
        ),
      ],
    );
  }
}

// Helper Widgets

class _ShowcaseLayout extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;

  const _ShowcaseLayout({
    required this.title,
    required this.description,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 32),
          ...children,
        ],
      ),
    );
  }
}

class _VariantCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;

  const _VariantCard({
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _SizeCard extends StatelessWidget {
  final ButtonSize size;
  final double height;
  final String description;

  const _SizeCard({
    required this.size,
    required this.height,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  size.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 12),
                Chip(
                  label: Text('${height.toInt()}px'),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            LokioButton(
              onPressed: () {},
              variant: ButtonVariant.primary,
              size: size,
              child: Text('${size.name} Button'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StateCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;

  const _StateCard({
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _IconCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _IconCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _ExampleCard({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _ExpandedCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;

  const _ExpandedCard({
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}
