import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutterhabitmaster/app/app.dart';

/// Theme selector widget that allows users to switch between light, dark, and system themes
class ThemeSelector extends StatelessWidget {
  final bool showLabels;
  final double iconSize;

  const ThemeSelector({
    super.key,
    this.showLabels = true,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    final themeStore = ThemeStoreProvider.of(context);
    
    if (themeStore == null) {
      return const SizedBox.shrink();
    }

    return Observer(
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ThemeOption(
              icon: Icons.light_mode_rounded,
              label: 'Light',
              isSelected: themeStore.themeMode == ThemeMode.light,
              onTap: () => themeStore.setThemeMode(ThemeMode.light),
              showLabel: showLabels,
              iconSize: iconSize,
            ),
            const SizedBox(width: 4),
            _ThemeOption(
              icon: Icons.dark_mode_rounded,
              label: 'Dark',
              isSelected: themeStore.themeMode == ThemeMode.dark,
              onTap: () => themeStore.setThemeMode(ThemeMode.dark),
              showLabel: showLabels,
              iconSize: iconSize,
            ),
            const SizedBox(width: 4),
            _ThemeOption(
              icon: Icons.settings_suggest_rounded,
              label: 'System',
              isSelected: themeStore.themeMode == ThemeMode.system,
              onTap: () => themeStore.setThemeMode(ThemeMode.system),
              showLabel: showLabels,
              iconSize: iconSize,
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeOption extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showLabel;
  final double iconSize;

  const _ThemeOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.showLabel,
    required this.iconSize,
  });

  @override
  State<_ThemeOption> createState() => _ThemeOptionState();
}

class _ThemeOptionState extends State<_ThemeOption>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            horizontal: widget.showLabel ? 16 : 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: widget.iconSize,
                color: widget.isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              if (widget.showLabel) ...[
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: widget.isSelected
                        ? Theme.of(context).colorScheme.onPrimaryContainer
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating theme toggle button (icon only)
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeStore = ThemeStoreProvider.of(context);
    
    if (themeStore == null) {
      return const SizedBox.shrink();
    }

    return Observer(
      builder: (context) {
        IconData icon;
        switch (themeStore.themeMode) {
          case ThemeMode.light:
            icon = Icons.light_mode_rounded;
            break;
          case ThemeMode.dark:
            icon = Icons.dark_mode_rounded;
            break;
          case ThemeMode.system:
            icon = Icons.settings_suggest_rounded;
            break;
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return RotationTransition(
              turns: Tween<double>(begin: 0.8, end: 1.0).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: IconButton(
            key: ValueKey(themeStore.themeMode),
            icon: Icon(icon),
            onPressed: () => themeStore.toggleTheme(),
            tooltip: 'Change theme',
          ),
        );
      },
    );
  }
}
