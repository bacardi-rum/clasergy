import 'package:clasergy/controllers/coach_controller.dart';
import 'package:clasergy/models/coach_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CoachView extends StatefulWidget {
  const CoachView({super.key});

  @override
  State<StatefulWidget> createState() => _CoachViewState();
}

class _CoachViewState extends State<CoachView> {
  final coachModel = CoachModel();
  final coachController = Get.find<CoachController>(tag: 'coach');

  @override
  void initState() {
    super.initState();
    coachController.refreshCoachList();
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
                  coachController.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : coachController.coachList.isEmpty
                      ? Center(child: Text('暂无数据'))
                      : ListView.builder(
                        itemCount: coachController.coachList.length,
                        itemBuilder: (context, index) {
                          final coach = coachController.coachList[index];
                          return InkWell(
                            onLongPress: () {
                              HapticFeedback.mediumImpact();
                              showDialog(
                                context: context,
                                builder: (_context) {
                                  return AlertDialog(
                                    title: Text('删除'),
                                    content: Text('确定删除教练 ${coach.name} 吗？'),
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
                                          coachModel.delete(coach.id!).then((
                                            success,
                                          ) {
                                            coachController.refreshCoachList();
                                          });
                                        },
                                        child: Text('删除'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: ListTile(title: Text(coach.name)),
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
