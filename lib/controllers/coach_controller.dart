import 'package:clasergy/models/coach_model.dart';
import 'package:get/get.dart';

class CoachController extends GetxController {
  final coachList = <Coach>[].obs;

  final _isLoading = true.obs;

  bool get isLoading => _isLoading.value;

  Future<void> refreshCoachList() async {
    _isLoading.value = true;
    return CoachModel()
        .query(where: 'is_deleted=?', whereArgs: [0])
        .then((coachList) {
          this.coachList.value = coachList.reversed.toList();
        })
        .whenComplete(() => _isLoading.value = false);
  }
}