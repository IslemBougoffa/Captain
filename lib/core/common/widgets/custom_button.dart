import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/theme/app_theme.dart';

enum ButtonVariant { filled, outlined, ghost }

class CustomButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final VoidCallback? onPressed;
  final double? width;
  final double height;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final ButtonVariant variant;
  final bool isLoading;
  final bool disabled;
  final double? elevation;
  final TextStyle? textStyle;
  final BorderSide? borderSide;
  final double? fontSize;

  const CustomButton({
    super.key,
    this.text,
    this.child,
    required this.onPressed,
    this.width,
    this.height = 60,
    this.borderRadius = 10,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.textColor,
    this.leadingIcon,
    this.trailingIcon,
    this.variant = ButtonVariant.filled,
    this.isLoading = false,
    this.disabled = false,
    this.elevation,
    this.textStyle,
    this.borderSide,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    /// Default colors based on variant
    final Color defaultBackground = switch (variant) {
      ButtonVariant.filled => theme.colorScheme.primary,
      ButtonVariant.outlined => AppTheme.greyDarkColor,
      ButtonVariant.ghost => Colors.transparent,
    };
    final Color defaultTextColor = switch (variant) {
      ButtonVariant.filled => Colors.white,
      ButtonVariant.outlined => Colors.white,
      ButtonVariant.ghost => theme.colorScheme.primary,
    };
    return Container(
      width: width ?? MediaQuery.sizeOf(context).width,
      height: height.h,
      margin: margin,
      child: Material(
        color: backgroundColor ?? defaultBackground,
        elevation: elevation ?? 0,
        borderRadius: BorderRadius.circular(borderRadius!),
        child: Theme(
          data: ThemeData(splashFactory: NoSplash.splashFactory),
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            borderRadius: BorderRadius.circular(borderRadius!),
            onTap: disabled || isLoading ? null : onPressed,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius!),
                border: variant == ButtonVariant.outlined
                    ? Border.all(color: disabled ? AppTheme.primaryColor : (borderSide?.color ?? AppTheme.whiteColor), width: borderSide?.width ?? 1)
                    : null,
              ),
              padding: padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: isLoading
                  ? _buildLoader(defaultTextColor)
                  : child ?? _buildButtonContent(disabled ? AppTheme.whiteColor : defaultTextColor, theme, context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoader(Color defaultTextColor) {
    return SizedBox(
      height: 20,
      width: 20,
      child: Center(child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(defaultTextColor))),
    );
  }

  Widget _buildButtonContent(Color defaultTextColor, ThemeData theme, BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (leadingIcon != null) ...[Positioned(left: 0, child: leadingIcon!)],
        if (trailingIcon != null) ...[Positioned(right: 0, child: trailingIcon!)],
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text ?? "",
              style: textStyle ?? Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: fontSize ?? 16.sp,
                    color: textColor ?? AppTheme.textPrimaryColor,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
