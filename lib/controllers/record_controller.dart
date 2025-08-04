import 'package:clasergy/models/record_model.dart';
import 'package:get/get.dart';

class RecordController extends GetxController {
  final RxList<Record> recordList = <Record>[].obs;
  final Rx<bool> isLoading = true.obs;

  final Rx<String> _filter = ''.obs;

  List<Record> get todayRecords {
    final now = DateTime.now();
    final todayStart =
        DateTime(now.year, now.month, now.day, 0, 0, 0).millisecondsSinceEpoch;
    final todayEnd =
        DateTime(
          now.year,
          now.month,
          now.day,
          23,
          59,
          59,
        ).millisecondsSinceEpoch;
    return recordList.where((record) {
      return record.date >= todayStart && record.date <= todayEnd;
    }).toList();
  }

  set filter(String value) {
    _filter.value = value;
  }

  List<Record> get filteredRecords {
    return recordList
        .where((record) {
          final date = DateTime.fromMillisecondsSinceEpoch(record.date);
          print(
            '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
          );
          return record.title.contains(_filter.value) ||
              record.gym_name.contains(_filter.value) ||
              record.coach_name.contains(_filter.value) ||
              record.gym_brand.contains(_filter.value) ||
              '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}'
                  .contains(_filter.value);
        })
        .toList();
  }

  Future<void> refreshRecordList() {
    isLoading.value = true;
    return RecordModel()
        .query(where: 'is_deleted=?', whereArgs: [0])
        .then((records) {
          recordList.value = records.reversed.toList();
        })
        .whenComplete(() {
          isLoading.value = false;
        });
  }
}
