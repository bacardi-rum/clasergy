import 'package:clasergy/models/record_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:moon_design/moon_design.dart';

class ItemDetail extends StatelessWidget {
  final Record item;

  const ItemDetail({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final (
      :id,
      :imgUrl,
      :title,
      :gym_name,
      :gym_brand,
      :begin_time,
      :end_time,
      :coach_name,
      :date,
    ) = item;
    final dateTime = DateTime.fromMillisecondsSinceEpoch(date);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 36.sp,
            fontWeight: FontWeight.w600,
            color: ColorScheme.of(context).primary,
            height: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 18.h, bottom: 18.h),
          child: Column(
            spacing: 18.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${dateTime.year}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.day.toString().padLeft(2, '0')}｜$begin_time-$end_time',
                style: TextStyle(height: 1),
              ),
              Text(coach_name, style: TextStyle(height: 1)),
            ],
          ),
        ),
        Row(
          children: [
            MoonTag(
              label: Text(gym_brand),
              borderRadius: BorderRadius.circular(12.r),
            ),
            SizedBox(width: 6.w),
            Text(
              gym_name,
              style: TextStyle(color: ColorScheme.of(context).secondary),
            ),
          ],
        ),
      ],
    );
  }
}
