import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';

enum DuoButtonColor {
  green,
  blue,
  yellow,
  purple,
  red,
  white,
}

typedef DuoButtonVariant = DuoButtonColor;

class DuoButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;
  final DuoButtonColor color;
  final bool isFullWidth;
  final double height;
  final double? fontSize;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;

  const DuoButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    DuoButtonColor? color,
    DuoButtonColor? variant,
    this.isFullWidth = true,
    this.height = 50.0,
    this.fontSize,
    this.isLoading = false,
    this.padding,
  }) : color = variant ?? color ?? DuoButtonColor.green;

  @override
  State<DuoButton> createState() => _DuoButtonState();
}

class _DuoButtonState extends State<DuoButton> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  (Color bg, Color borderBottom, Color textColor) _getColors() {
    switch (widget.color) {
      case DuoButtonColor.green:
        return (AppColors.green, AppColors.greenDark, Colors.white);
      case DuoButtonColor.blue:
        return (AppColors.blue, AppColors.blueDark, Colors.white);
      case DuoButtonColor.yellow:
        return (AppColors.yellow, AppColors.yellowDark, const Color(0xFF4A3800));
      case DuoButtonColor.purple:
        return (AppColors.purple, AppColors.purpleDark, Colors.white);
      case DuoButtonColor.red:
        return (AppColors.red, AppColors.redDark, Colors.white);
      case DuoButtonColor.white:
        return (Colors.white, const Color(0xFFE0E0E0), AppColors.textPrimary);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, borderBottom, textColor) = _getColors();
    final isEnabled = widget.onPressed != null && !widget.isLoading;

    Color bgColor = isEnabled ? bg : AppColors.disabledBg;
    if (_isHovered && isEnabled && !_isPressed) {
      if (widget.color == DuoButtonColor.white) {
        bgColor = const Color(0xFFF7F7F7);
      } else {
        bgColor = Color.lerp(bg, Colors.white, 0.08) ?? bg;
      }
    }

    final shadowColor = isEnabled ? borderBottom : AppColors.disabledBorder;
    final effectiveTextColor = isEnabled ? textColor : AppColors.disabledText;

    final double bottomOffset = _isPressed ? 1.0 : 4.0;
    final double topMargin = _isPressed ? 3.0 : 0.0;

    return FocusableActionDetector(
      enabled: isEnabled,
      onShowFocusHighlight: (focused) {
        if (mounted) setState(() => _isFocused = focused);
      },
      onShowHoverHighlight: (hovered) {
        if (mounted) setState(() => _isHovered = hovered);
      },
      mouseCursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTapDown: isEnabled
            ? (_) {
                HapticFeedback.lightImpact();
                setState(() => _isPressed = true);
              }
            : null,
        onTapUp: isEnabled
            ? (_) {
                setState(() => _isPressed = false);
                widget.onPressed?.call();
              }
            : null,
        onTapCancel: () {
          if (_isPressed) setState(() => _isPressed = false);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 60),
          curve: Curves.easeOut,
          margin: EdgeInsets.only(top: topMargin, bottom: 4.0 - bottomOffset),
          width: widget.isFullWidth ? double.infinity : null,
          constraints: BoxConstraints(
            minHeight: widget.height < AppTokens.buttonMinHeight
                ? AppTokens.buttonMinHeight
                : widget.height,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isFocused
                  ? AppColors.blue
                  : (widget.color == DuoButtonColor.white
                      ? const Color(0xFFE5E5E5)
                      : Colors.white.withValues(alpha: 0.20)),
              width: _isFocused ? 2.5 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                offset: Offset(0, bottomOffset),
                blurRadius: 0,
              ),
            ],
          ),
          padding: widget.padding ??
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          alignment: Alignment.center,
          child: widget.isLoading
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(effectiveTextColor),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(
                        widget.icon,
                        color: effectiveTextColor,
                        size: (widget.fontSize ?? 14) + 4,
                      ),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(
                        widget.text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: effectiveTextColor,
                          fontSize: widget.fontSize ?? 14,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.4,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
