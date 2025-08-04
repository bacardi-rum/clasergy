import 'package:clasergy/models/course_model.dart';
import 'package:get/get.dart';

class CourseController extends GetxController {
  final courseList = <Course>[].obs;

  final _isLoading = true.obs;

  bool get isLoading => _isLoading.value;

  Future<void> refreshCourseList() async {
    _isLoading.value = true;
    return CourseModel()
        .query(where: 'is_deleted=?', whereArgs: [0])
        .then((courseList) {
          this.courseList.value = courseList.reversed.toList();
        })
        .whenComplete(() => _isLoading.value = false);
  }
}