import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:diaz_mobprog/constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.isPrimary = true,
  });

  final String text;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: ScreenUtil().setSp(15)),
      label: Text(text, style: TextStyle(fontSize: ScreenUtil().setSp(13))),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? fbPrimary : fbLightPrimary,
        foregroundColor: isPrimary ? fbTextColorWhite : fbDarkPrimary,
        elevation: 0,
        padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(10)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        ),
      ),
    );
  }
}
