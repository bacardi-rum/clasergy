import 'package:clasergy/components/record_list_item.dart';
import 'package:clasergy/controllers/record_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TodayView extends StatefulWidget {
  const TodayView({super.key});

  @override
  State<StatefulWidget> createState() => _TodayViewState();
}

class _TodayViewState extends State<TodayView> {
  final recordController = Get.find<RecordController>(tag: 'record');

  @override
  void initState() {
    super.initState();
    recordController.refreshRecordList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Obx(
            () =>
                recordController.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : recordController.todayRecords.isNotEmpty
                    ? ListView.builder(
                      itemCount: recordController.todayRecords.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 6.h),
                          child: RecordListItem(
                            item: recordController.todayRecords[index],
                          ),
                        );
                      },
                    )
                    : const Center(child: Text('今天还没有记录')),
          ),
        ),
      ],
    );
  }
}
