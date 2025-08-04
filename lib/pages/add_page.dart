import 'dart:io';
import 'package:clasergy/components/combobox_single_select.dart';
import 'package:clasergy/controllers/coach_controller.dart';
import 'package:clasergy/controllers/course_controller.dart';
import 'package:clasergy/controllers/gym_controller.dart';
import 'package:clasergy/controllers/record_controller.dart';
import 'package:clasergy/models/coach_model.dart';
import 'package:clasergy/models/course_model.dart';
import 'package:clasergy/models/gym_model.dart';
import 'package:clasergy/models/record_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:moon_design/moon_design.dart';

class AddPage extends StatefulWidget {
  final String imgPath;

  const AddPage({super.key, required this.imgPath});

  @override
  State<StatefulWidget> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final recordController = Get.find<RecordController>(tag: 'record');
  final courseController = Get.find<CourseController>(tag: 'course');
  final gymController = Get.find<GymController>(tag: 'gym');
  final coachController = Get.find<CoachController>(tag: 'coach');
  final _dateTextController = TextEditingController();
  final _beginTimeTextController = TextEditingController();
  final _endTimeTextController = TextEditingController();

  Course? _selectedCourse;
  Gym? _selectedGym;
  Coach? _selectedCoach;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('添加记录')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18.r),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 30.h,
                    children: [
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: Image.file(
                          File(widget.imgPath),
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          spacing: 24.h,
                          children: [
                            FutureBuilder(
                              future: courseController.refreshCourseList(),
                              builder: (context, snapshot) {
                                return ComboboxSingleSelect(
                                  hintText: '选择课程',
                                  options:
                                      courseController.courseList
                                          .map(
                                            (course) => (
                                              text: course.name,
                                              value: course.name,
                                              leading: null,
                                              trailing: null,
                                              data: course,
                                            ),
                                          )
                                          .toList(),
                                  onSelected:
                                      (index, option) =>
                                          _selectedCourse = option.data,
                                );
                              },
                            ),
                            FutureBuilder(
                              future: gymController.refreshGymList(),
                              builder: (context, snapshot) {
                                return ComboboxSingleSelect(
                                  hintText: '选择健身房',
                                  options:
                                      gymController.gymList
                                          .map(
                                            (course) => (
                                              text: course.name,
                                              value: course.name,
                                              leading: null,
                                              trailing: Text(
                                                course.brand_name,
                                                style: TextStyle(
                                                  color:
                                                      ColorScheme.of(
                                                        context,
                                                      ).secondary,
                                                  fontSize: 24.sp,
                                                ),
                                              ),
                                              data: course,
                                            ),
                                          )
                                          .toList(),
                                  onSelected:
                                      (index, option) =>
                                          _selectedGym = option.data,
                                );
                              },
                            ),
                            FutureBuilder(
                              future: coachController.refreshCoachList(),
                              builder: (context, snapshot) {
                                return ComboboxSingleSelect(
                                  hintText: '选择教练',
                                  options:
                                      coachController.coachList
                                          .map(
                                            (coach) => (
                                              text: coach.name,
                                              value: coach.name,
                                              leading: null,
                                              trailing: null,
                                              data: coach,
                                            ),
                                          )
                                          .toList(),
                                  onSelected:
                                      (index, option) =>
                                          _selectedCoach = option.data,
                                );
                              },
                            ),
                            MoonTextInput(
                              canRequestFocus: false,
                              controller: _dateTextController,
                              activeBorderColor:
                                  ColorScheme.of(context).primary,
                              hintText: '选择日期',
                              onTap: () {
                                showDatePicker(
                                  context: context,
                                  firstDate:
                                      DateTime.fromMillisecondsSinceEpoch(0),
                                  lastDate: DateTime.now(),
                                ).then((date) {
                                  if (date != null) {
                                    _dateTextController.text =
                                        '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
                                  }
                                });
                              },
                            ),
                            MoonTextInput(
                              canRequestFocus: false,
                              controller: _beginTimeTextController,
                              activeBorderColor:
                                  ColorScheme.of(context).primary,
                              hintText: '选择开始时间',
                              onTap: () {
                                showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                ).then((time) {
                                  if (time != null) {
                                    _beginTimeTextController.text =
                                        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                                  }
                                });
                              },
                            ),
                            MoonTextInput(
                              canRequestFocus: false,
                              controller: _endTimeTextController,
                              activeBorderColor:
                                  ColorScheme.of(context).primary,
                              hintText: '选择结束时间',
                              onTap: () {
                                showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                ).then((time) {
                                  if (time != null) {
                                    _endTimeTextController.text =
                                        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 900.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final Record data = (
            id: null,
            imgUrl: widget.imgPath,
            title: _selectedCourse?.name ?? '',
            gym_name: _selectedGym?.name ?? '',
            gym_brand: _selectedGym?.brand_name ?? '',
            coach_name: _selectedCoach?.name ?? '',
            date:
                DateTime.parse(
                  _dateTextController.text.split('.').join('-'),
                ).millisecondsSinceEpoch,
            begin_time: _beginTimeTextController.text,
            end_time: _endTimeTextController.text,
          );
          RecordModel().insert(data).then((success) {
            Navigator.pop(context);
            recordController.refreshRecordList();
          });
        },
        child: Icon(Icons.upload),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
