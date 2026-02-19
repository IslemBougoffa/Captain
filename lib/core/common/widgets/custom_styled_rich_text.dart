import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomStyledRichText extends StatelessWidget {
  final String text;
  final List<String>? highlightedWords;
  final bool isTablet;
  final TextAlign textAlign;
  final Color defaultColor;

  const CustomStyledRichText({
    super.key,
    required this.text,
    this.highlightedWords,
    this.isTablet = false,
    this.textAlign = TextAlign.start,
    this.defaultColor = AppTheme.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      textDirection: TextDirection.ltr,
      text: TextSpan(
        style: Theme.of(
          context,
        ).textTheme.headlineLarge!.copyWith(fontWeight: FontWeight.w600, fontSize: isTablet ? 36.sp : 32.sp, color: defaultColor),
        children: text.split(' ').map((word) {
          final bool isHighlighted = highlightedWords?.contains(word) ?? false;
          final Color wordColor = isHighlighted ? defaultColor : AppTheme.whiteColor;
          return TextSpan(
            children: [
              TextSpan(
                text: word[0],
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: isTablet ? 58.sp : 48.sp, color: wordColor, fontWeight: FontWeight.w600),
                // style: TextStyle(fontSize: isTablet ? 58.sp : 48.sp, fontWeight: FontWeight.w600, color: wordColor),
              ),
              TextSpan(
                text: '${word.substring(1)} ',
                // style: TextStyle(fontSize: isTablet ? 36.sp : 32.sp, fontWeight: FontWeight.w600, color: wordColor),
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: isTablet ? 36.sp : 32.sp, color: wordColor, fontWeight: FontWeight.w600),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
