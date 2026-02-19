import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomDropdownFormField<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String? Function(T?)? validator;
  final void Function(T?)? onChanged;
  final String? hintText;
  final bool? enabled;
  final TextStyle? textStyle;
  final Widget? prefix, suffix;

  const CustomDropdownFormField({
    super.key,
    required this.items,
    required this.value,
    this.validator,
    this.onChanged,
    this.prefix,
    this.suffix,
    this.hintText,
    this.textStyle,
    this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(10.r)),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        dropdownColor: AppTheme.greyLightColor,
        isExpanded: true,
        alignment: Alignment.centerLeft,
        onChanged: onChanged,
        validator: validator != null ? (value) => validator!(value) : null,
        icon: suffix ?? SvgPicture.asset(AppAssets.downArrowIcon),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          border: InputBorder.none,
          prefix: prefix,
          hintText: hintText,
          hintStyle: theme.textTheme.labelSmall?.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w400, color: AppTheme.whiteColor),
        ),
        items: items.map((T item) {
          return DropdownMenuItem<T>(
            value: item,
            child: Text(
              item.toString(),
              style: textStyle ?? theme.textTheme.labelMedium?.copyWith(color: AppTheme.whiteColor, fontSize: 16.sp, fontWeight: FontWeight.w400),
            ),
          );
        }).toList(),
      ),
    );
  }
}
