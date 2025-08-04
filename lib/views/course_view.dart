import 'package:clasergy/controllers/course_controller.dart';
import 'package:clasergy/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CourseView extends StatefulWidget {
  const CourseView({super.key});

  @override
  State<StatefulWidget> createState() => _CourseViewState();
}

class _CourseViewState extends State<CourseView> {
  final courseModel = CourseModel();
  final courseController = Get.find<CourseController>(tag: 'course');

  @override
  void initState() {
    super.initState();
    courseController.refreshCourseList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 18.h, bottom: 18.h),
      child: Column(
        children: [
          Expanded(
            child: Obx(
              () =>
                  courseController.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : courseController.courseList.isEmpty
                      ? Center(child: Text('暂无数据'))
                      : ListView.builder(
                        itemCount: courseController.courseList.length,
                        itemBuilder: (context, index) {
                          final course = courseController.courseList[index];
                          return InkWell(
                            onLongPress: () {
                              HapticFeedback.mediumImpact();
                              showDialog(
                                context: context,
                                builder: (_context) {
                                  return AlertDialog(
                                    title: Text('删除'),
                                    content: Text('确定删除课程 ${course.name} 吗？'),
                                    actions: [
                                      FilledButton.tonal(
                                        onPressed: () {
                                          Navigator.pop(_context);
                                        },
                                        child: Text('取消'),
                                      ),
                                      FilledButton(
                                        style: FilledButton.styleFrom(
                                          backgroundColor:
                                              ColorScheme.of(_context).error,
                                        ),
                                        onPressed: () {
                                          Navigator.pop(_context);
                                          courseModel.delete(course.id!).then((
                                            success,
                                          ) {
                                            courseController
                                                .refreshCourseList();
                                          });
                                        },
                                        child: Text('删除'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: ListTile(title: Text(course.name)),
                          );
                        },
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
