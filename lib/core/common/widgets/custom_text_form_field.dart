import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomTextFormField extends StatefulWidget {
  final InputBorder? focusedBorder, enabledBorder, errorBorder;
  final InputDecoration? decoration;
  final String? prefixSvgAsset;
  final Widget? suffixIcon, prefixWidget;
  final Color? fillColor, cursorColor, borderColor;
  final Color? prefixActiveColor, prefixInactiveColor;
  final bool? filled, obscureText;
  final TextStyle? textStyle, labelStyle, hintStyle;
  final TextInputType? keyboardType;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final Function(PointerDownEvent)? onTapOutside;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final Function(String)? onFieldSubmitted;
  final AutovalidateMode? autoValidateMode;
  final int? maxLines, maxLength;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;
  final BorderRadius? borderRadiusAll;
  final EdgeInsets? contentPadding;
  final List<TextInputFormatter>? inputFormatters;
  final bool? readOnly;
  final void Function()? onTap;
  final String? hintText;
  final TextAlign? textAlign;
  final Widget? Function(BuildContext, {required int currentLength, required bool isFocused, required int? maxLength})? buildCounter;

  const CustomTextFormField({
    super.key,
    required this.controller,
    this.hintText,
    this.hintStyle,
    this.focusNode,
    this.onTapOutside,
    this.onChanged,
    this.textCapitalization,
    this.prefixSvgAsset,
    this.suffixIcon,
    this.focusedBorder,
    this.enabledBorder,
    this.errorBorder,
    this.decoration,
    this.fillColor,
    this.filled = true,
    this.cursorColor,
    this.textStyle,
    this.labelStyle,
    this.obscureText,
    this.keyboardType,
    this.validator,
    this.onSaved,
    this.onFieldSubmitted,
    this.autoValidateMode,
    this.maxLines = 1,
    this.inputFormatters,
    this.textInputAction,
    this.readOnly = false,
    this.borderRadiusAll,
    this.onTap,
    this.buildCounter,
    this.borderColor,
    this.maxLength,
    this.prefixActiveColor,
    this.prefixInactiveColor,
    this.textAlign,
    this.prefixWidget,
    this.contentPadding,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late FocusNode _focusNode;
  late ValueNotifier<bool> _isFocusedNotifier;
  late ValueNotifier<bool> _hasTextNotifier;

  @override
  void initState() {
    super.initState();

    _focusNode = widget.focusNode ?? FocusNode();
    _isFocusedNotifier = ValueNotifier<bool>(_focusNode.hasFocus);
    _hasTextNotifier = ValueNotifier<bool>(widget.controller.text.isNotEmpty);

    _focusNode.addListener(() {
      _isFocusedNotifier.value = _focusNode.hasFocus;
    });

    widget.controller.addListener(() {
      _hasTextNotifier.value = widget.controller.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    _isFocusedNotifier.dispose();
    _hasTextNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;

        return ValueListenableBuilder<bool>(
          valueListenable: _isFocusedNotifier,
          builder: (context, isFocused, _) {
            return ValueListenableBuilder<bool>(
              valueListenable: _hasTextNotifier,
              builder: (context, hasText, __) {
                final bool isActive = isFocused || hasText;

                return TextFormField(
                  keyboardAppearance: Brightness.dark,
                  textAlign: widget.textAlign ?? TextAlign.start,
                  onTapOutside: widget.onTapOutside,
                  textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
                  controller: widget.controller,
                  focusNode: _focusNode,
                  onChanged: widget.onChanged,
                  onSaved: widget.onSaved,
                  validator: widget.validator,
                  onFieldSubmitted: widget.onFieldSubmitted,
                  cursorColor: widget.cursorColor ?? AppTheme.primaryColor,
                  style:
                      widget.textStyle ??
                      theme.textTheme.bodyLarge?.copyWith(
                        color: AppTheme.whiteColor,
                        fontSize: isLargeScreen ? 26.sp : 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                  keyboardType: widget.keyboardType,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  textInputAction: widget.textInputAction,
                  inputFormatters: widget.inputFormatters,
                  readOnly: widget.readOnly ?? false,
                  onTap: widget.onTap,
                  buildCounter: widget.buildCounter,
                  obscureText: widget.obscureText ?? false,
                  obscuringCharacter: "*",
                  selectionControls: CupertinoTextSelectionControls(),
                  maxLines: widget.maxLines,
                  maxLength: widget.maxLength,
                  decoration:
                      widget.decoration ??
                      InputDecoration(
                        prefixIconConstraints: BoxConstraints(minWidth: 40.w, minHeight: 24.h),
                        suffixIconConstraints: BoxConstraints(minWidth: 40.w, minHeight: 24.h),
                        contentPadding: widget.contentPadding ?? EdgeInsets.all(18.r),
                        counter: const SizedBox.shrink(),
                        enabledBorder:
                            widget.enabledBorder ??
                            OutlineInputBorder(
                              borderRadius: widget.borderRadiusAll ?? BorderRadius.circular(10.r),
                              borderSide: BorderSide(color: widget.borderColor ?? AppTheme.greyLightColor),
                            ),
                        focusedBorder:
                            widget.focusedBorder ??
                            OutlineInputBorder(
                              borderRadius: widget.borderRadiusAll ?? BorderRadius.circular(10.r),
                              borderSide: const BorderSide(color: AppTheme.greyLightColor),
                            ),
                        errorBorder:
                            widget.errorBorder ??
                            OutlineInputBorder(
                              borderRadius: widget.borderRadiusAll ?? BorderRadius.circular(10.r),
                              borderSide: const BorderSide(color: AppTheme.errorColor),
                            ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: widget.borderRadiusAll ?? BorderRadius.circular(10.r),
                          borderSide: const BorderSide(color: AppTheme.greyLightColor),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: widget.borderRadiusAll ?? BorderRadius.circular(10.r),
                          borderSide: BorderSide(color: widget.borderColor ?? AppTheme.greyLightColor),
                        ),
                        errorMaxLines: 2,
                        prefixIcon:
                            widget.prefixWidget ??
                            (widget.prefixSvgAsset == null
                                ? null
                                : Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: SvgPicture.asset(
                                      widget.prefixSvgAsset!,
                                      height: 24.h,
                                      width: 24.h,
                                      fit: BoxFit.cover,
                                      colorFilter: ColorFilter.mode(
                                        isActive
                                            ? (widget.prefixActiveColor ?? AppTheme.primaryColor)
                                            : (widget.prefixInactiveColor ?? AppTheme.greyDarkColor),
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  )),
                        suffixIcon: widget.suffixIcon,
                        errorStyle: theme.textTheme.labelMedium!.copyWith(color: AppTheme.errorColor),
                        hintText: widget.hintText,
                        hintStyle:
                            widget.hintStyle ??
                            theme.textTheme.bodyLarge?.copyWith(
                              color: AppTheme.greyDarkColor,
                              fontSize: isLargeScreen ? 26.sp : 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                        fillColor: widget.fillColor ?? AppTheme.greyLightColor,
                        filled: widget.filled ?? false,
                      ),
                );
              },
            );
          },
        );
      },
    );
  }
}
