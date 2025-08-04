import 'package:clasergy/controllers/profile_controller.dart';
import 'package:clasergy/views/coach_view.dart';
import 'package:clasergy/views/course_view.dart';
import 'package:clasergy/views/gym_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<StatefulWidget> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView>
    with TickerProviderStateMixin {
  late final TabController? _tabController = TabController(
    length: 3,
    vsync: this,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.r),
      child: Scaffold(
        appBar: TabBar(
          controller: _tabController,
          tabs: ProfileController.tabs,
        ),
        body: TabBarView(
          controller: _tabController,
          children: [CourseView(), GymView(), CoachView()],
        ),
        persistentFooterButtons: [
          FilledButton.tonal(
            onPressed: () {
              ProfileController.callAddCourseDialog(context);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.add), SizedBox(width: 6.w), Text('课程')],
            ),
          ),
          FilledButton.tonal(
            onPressed: () {
              ProfileController.callAddGymDialog(context);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.add), SizedBox(width: 6.w), Text('健身房')],
            ),
          ),
          FilledButton.tonal(
            onPressed: () {
              ProfileController.callAddCoachDialog(context);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.add), SizedBox(width: 6.w), Text('教练')],
            ),
          ),
        ],
      ),
    );
  }
}
