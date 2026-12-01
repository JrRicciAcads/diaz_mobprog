import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:diaz_mobprog/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(42),
              backgroundColor: fbLightPrimary,
              child: Icon(
                Icons.person,
                size: ScreenUtil().setSp(48),
                color: fbPrimary,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(12)),
            Text(
              'Steve Rogers',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(22),
                fontWeight: FontWeight.bold,
                color: fbDarkPrimary,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(4)),
            Text(
              '@captainamerica',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(14),
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(20)),
            Card(
              color: fbTextColorWhite,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(28),
                  vertical: ScreenUtil().setHeight(16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ProfileStat(label: 'Posts', value: '12'),
                    SizedBox(width: ScreenUtil().setWidth(32)),
                    _ProfileStat(label: 'Friends', value: '248'),
                    SizedBox(width: ScreenUtil().setWidth(32)),
                    _ProfileStat(label: 'Photos', value: '36'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: ScreenUtil().setSp(18),
            fontWeight: FontWeight.bold,
            color: fbPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: ScreenUtil().setSp(12),
            color: fbDarkPrimary,
          ),
        ),
      ],
    );
  }
}
