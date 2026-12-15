import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';

class DuoCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color borderColor;
  final Color bottomBorderColor;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final bool isInteractive;
  final bool isSelected;
  final bool isDisabled;

  const DuoCard({
    super.key,
    required this.child,
    this.onTap,
    this.backgroundColor = Colors.white,
    this.borderColor = const Color(0xFFE5E5E5),
    this.bottomBorderColor = const Color(0xFFE5E5E5),
    this.borderRadius = 18.0,
    this.borderWidth = 2.0,
    this.padding = const EdgeInsets.all(16.0),
    this.margin,
    this.isInteractive = true,
    this.isSelected = false,
    this.isDisabled = false,
  });

  @override
  State<DuoCard> createState() => _DuoCardState();
}

class _DuoCardState extends State<DuoCard> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final canTap = widget.onTap != null && widget.isInteractive && !widget.isDisabled;
    final double bottomOffset = _isPressed ? 1.0 : 3.5;
    final double topOffset = _isPressed ? 2.5 : 0.0;

    Color effectiveBg = widget.isDisabled ? AppColors.disabledBg : widget.backgroundColor;
    if (_isHovered && canTap && !_isPressed) {
      effectiveBg = Color.lerp(effectiveBg, Colors.black, 0.03) ?? effectiveBg;
    }

    Color effectiveBorder = widget.isDisabled
        ? AppColors.disabledBorder
        : (_isFocused ? AppColors.blue : widget.borderColor);
    if (_isHovered && canTap && !widget.isSelected && !_isFocused) {
      effectiveBorder = Color.lerp(effectiveBorder, Colors.black, 0.12) ?? effectiveBorder;
    }

    final Color effectiveBottomBorder = widget.isDisabled
        ? AppColors.disabledBorder
        : widget.bottomBorderColor;

    return Container(
      margin: widget.margin,
      child: FocusableActionDetector(
        enabled: canTap,
        onShowFocusHighlight: (focused) {
          if (mounted) setState(() => _isFocused = focused);
        },
        onShowHoverHighlight: (hovered) {
          if (mounted) setState(() => _isHovered = hovered);
        },
        mouseCursor: canTap ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          onTapDown: canTap
              ? (_) {
                  HapticFeedback.selectionClick();
                  setState(() => _isPressed = true);
                }
              : null,
          onTapUp: canTap
              ? (_) {
                  setState(() => _isPressed = false);
                  widget.onTap?.call();
                }
              : null,
          onTapCancel: () {
            if (_isPressed) setState(() => _isPressed = false);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 60),
            curve: Curves.easeOut,
            margin: EdgeInsets.only(top: topOffset, bottom: 3.5 - bottomOffset),
            padding: widget.padding,
            decoration: BoxDecoration(
              color: effectiveBg,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: effectiveBorder,
                width: widget.isSelected || _isFocused
                    ? widget.borderWidth + 0.5
                    : widget.borderWidth,
              ),
              boxShadow: [
                BoxShadow(
                  color: effectiveBottomBorder,
                  offset: Offset(0, bottomOffset),
                  blurRadius: 0,
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
