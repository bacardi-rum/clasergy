import 'package:clasergy/models/gym_model.dart';
import 'package:get/get.dart';

class GymController extends GetxController {
  final gymList = <Gym>[].obs;

  final _isLoading = true.obs;

  bool get isLoading => _isLoading.value;

  Future<void> refreshGymList() async {
    _isLoading.value = true;
    return GymModel()
        .query(where: 'is_deleted=?', whereArgs: [0])
        .then((gymList) {
          this.gymList.value = gymList.reversed.toList();
        })
        .whenComplete(() => _isLoading.value = false);
  }
}
