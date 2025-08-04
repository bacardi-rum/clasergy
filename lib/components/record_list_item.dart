import 'package:clasergy/models/record_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:moon_design/moon_design.dart';

class RecordListItem extends StatelessWidget {
  final Record item;

  const RecordListItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final (
      :id,
      :imgUrl,
      :title,
      :begin_time,
      :end_time,
      :date,
      :gym_brand,
      :gym_name,
      :coach_name,
    ) = item;
    final dateTime = DateTime.fromMillisecondsSinceEpoch(date);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Get.toNamed('/image_page?from_today=1', arguments: item);
            },
            child: Container(
              height: 420.h,
              width: double.infinity,
              child: Image.asset(
                imgUrl,
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(24.r),
            child: Column(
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
                  padding: EdgeInsets.symmetric(vertical: 18.h),
                  child: Text(
                    '$begin_time-$end_time｜$coach_name',
                    style: TextStyle(height: 1),
                  ),
                  // ${dateTime.year}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.day.toString().padLeft(2, '0')}
                ),
                Row(
                  children: [
                    MoonTag(
                      label: Text(gym_brand),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      gym_name,
                      style: TextStyle(
                        color: ColorScheme.of(context).secondary,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
