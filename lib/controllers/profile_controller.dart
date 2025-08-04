import 'package:clasergy/controllers/coach_controller.dart';
import 'package:clasergy/controllers/course_controller.dart';
import 'package:clasergy/controllers/gym_controller.dart';
import 'package:clasergy/models/coach_model.dart';
import 'package:clasergy/models/course_model.dart';
import 'package:clasergy/models/gym_model.dart';
import 'package:clasergy/views/course_view.dart';
import 'package:clasergy/views/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:moon_design/moon_design.dart';

class ProfileController {
  static final tabs = const [
    Tab(text: '课程', icon: Icon(Icons.class_)),
    Tab(text: '健身房', icon: Icon(Icons.directions_run)),
    Tab(text: '教练', icon: Icon(Icons.people)),
  ];

  static final _courseFocusNode = FocusNode();
  static final _courseTextController = TextEditingController();

  static final _gymFocusNode = FocusNode();
  static final _gymBrandFocusNode = FocusNode();
  static final _gymTextController = TextEditingController();
  static final _gymBrandTextController = TextEditingController();

  static final _coachFocusNode = FocusNode();
  static final _coachTextController = TextEditingController();

  static void callAddCourseDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_context) {
        return AlertDialog(
          title: Text('添加课程'),
          content: MoonTextInput(
            autofocus: true,
            controller: _courseTextController,
            focusNode: _courseFocusNode,
            hintText: '请输入课程名称',
            textInputSize: MoonTextInputSize.lg,
            activeBorderColor: ColorScheme.of(_context).primary,
            onTapOutside: (event) => _courseFocusNode.unfocus(),
          ),
          actions: [
            FilledButton.tonal(
              onPressed: () => Navigator.pop(_context),
              child: Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(_context);
                CourseModel()
                    .insert((name: _courseTextController.text, id: null))
                    .then((success) {
                      _courseTextController.clear();
                      _courseFocusNode.unfocus();
                      final courseController = Get.find<CourseController>(
                        tag: 'course',
                      );
                      courseController.refreshCourseList();
                    });
              },
              child: Text('确定'),
            ),
          ],
        );
      },
    );
  }

  static void callAddGymDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_context) {
        return AlertDialog(
          title: Text('添加健身房'),
          content: Column(
            spacing: 12.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              MoonTextInput(
                autofocus: true,
                controller: _gymBrandTextController,
                focusNode: _gymBrandFocusNode,
                hintText: '请输入品牌名称',
                textInputSize: MoonTextInputSize.lg,
                activeBorderColor: ColorScheme.of(_context).primary,
                onTapOutside: (event) => _gymBrandFocusNode.unfocus(),
              ),
              MoonTextInput(
                controller: _gymTextController,
                focusNode: _gymFocusNode,
                hintText: '请输入健身房名称',
                textInputSize: MoonTextInputSize.lg,
                activeBorderColor: ColorScheme.of(_context).primary,
                onTapOutside: (event) => _gymFocusNode.unfocus(),
              ),
            ],
          ),
          actions: [
            FilledButton.tonal(
              onPressed: () => Navigator.pop(_context),
              child: Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(_context);
                GymModel()
                    .insert((
                      name: _gymTextController.text,
                      id: null,
                      brand_name: _gymBrandTextController.text,
                    ))
                    .then((success) {
                      _gymBrandTextController.clear();
                      _gymTextController.clear();
                      _gymBrandFocusNode.unfocus();
                      _gymFocusNode.unfocus();
                      final gymController = Get.find<GymController>(tag: 'gym');
                      gymController.refreshGymList();
                    });
              },
              child: Text('确定'),
            ),
          ],
        );
      },
    );
  }

  static void callAddCoachDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_context) {
        return AlertDialog(
          title: Text('添加教练'),
          content: MoonTextInput(
            autofocus: true,
            controller: _coachTextController,
            focusNode: _coachFocusNode,
            hintText: '请输入教练名称',
            textInputSize: MoonTextInputSize.lg,
            activeBorderColor: ColorScheme.of(_context).primary,
            onTapOutside: (event) => _coachFocusNode.unfocus(),
          ),
          actions: [
            FilledButton.tonal(
              onPressed: () => Navigator.pop(_context),
              child: Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(_context);
                CoachModel()
                    .insert((name: _coachTextController.text, id: null))
                    .then((success) {
                      _coachTextController.clear();
                      _coachFocusNode.unfocus();
                      final coachController = Get.find<CoachController>(
                        tag: 'coach',
                      );
                      coachController.refreshCoachList();
                    });
              },
              child: Text('确定'),
            ),
          ],
        );
      },
    );
  }
}
