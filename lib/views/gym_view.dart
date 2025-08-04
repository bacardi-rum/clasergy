import 'package:clasergy/controllers/course_controller.dart';
import 'package:clasergy/controllers/gym_controller.dart';
import 'package:clasergy/controllers/profile_controller.dart';
import 'package:clasergy/models/course_model.dart';
import 'package:clasergy/models/gym_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:moon_design/moon_design.dart';

class GymView extends StatefulWidget {
  const GymView({super.key});

  @override
  State<StatefulWidget> createState() => _GymViewState();
}

class _GymViewState extends State<GymView> {
  final gymModel = GymModel();
  final gymController = Get.find<GymController>(tag: 'gym');

  @override
  void initState() {
    super.initState();
    gymController.refreshGymList();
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
                  gymController.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : gymController.gymList.isEmpty
                      ? Center(child: const Text('暂无数据'))
                      : ListView.builder(
                        itemCount: gymController.gymList.length,
                        itemBuilder: (context, index) {
                          final gym = gymController.gymList[index];
                          return InkWell(
                            onLongPress: () {
                              HapticFeedback.mediumImpact();
                              showDialog(
                                context: context,
                                builder: (_context) {
                                  return AlertDialog(
                                    title: Text('删除'),
                                    content: Text(
                                      '确定删除健身房 ${gym.brand_name}-${gym.name} 吗？',
                                    ),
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
                                          gymModel.delete(gym.id!).then((
                                            success,
                                          ) {
                                            gymController.refreshGymList();
                                          });
                                        },
                                        child: Text('删除'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: ListTile(
                              title: Text(gym.name),
                              trailing: MoonTag(label: Text(gym.brand_name)),
                            ),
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
