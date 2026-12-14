import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated', // 'elevated' | 'outlined' | 'text'
    required this.buttonName,
    this.fontColor,
    required this.onPressed,
    this.outlineColor = FB_PRIMARY,
    this.backgroundColor = FB_PRIMARY,
  });

  final String buttonType, buttonName;
  final Color? fontColor;
  final Color outlineColor, backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final String type = buttonType.toLowerCase();
    final bool isElevated = type != 'outlined' && type != 'text';

    final Widget label = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      // dark text on the pink filled button, light text otherwise
      color: fontColor ?? (isElevated ? FB_BACKGROUND : FB_TEXT_COLOR_WHITE),
    );

    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );

    switch (type) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: outlineColor),
          ),
          child: label,
        );
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: label,
        );
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: padding,
            shape: shape,
            backgroundColor: backgroundColor,
          ),
          child: label,
        );
    }
  }
}