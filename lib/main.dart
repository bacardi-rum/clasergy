import 'package:clasergy/controllers/coach_controller.dart';
import 'package:clasergy/controllers/course_controller.dart';
import 'package:clasergy/controllers/gym_controller.dart';
import 'package:clasergy/controllers/record_controller.dart';
import 'package:clasergy/models/database.dart';
import 'package:clasergy/pages/add_page.dart';
import 'package:clasergy/pages/image_page.dart';
import 'package:clasergy/pages/index_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DataBase.initialize();
  Get.put(CourseController(), tag: 'course', permanent: true);
  Get.put(GymController(), tag: 'gym', permanent: true);
  Get.put(CoachController(), tag: 'coach', permanent: true);
  Get.put(RecordController(), tag: 'record', permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(750, 1624),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        theme: ThemeData.from(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        initialRoute: '/',
        getPages: [
          GetPage(name: '/', page: () => const IndexPage()),
          GetPage(
            name: '/image_page',
            page: () {
              return ImagePage(item: Get.arguments);
            },
          ),
          GetPage(
            name: '/add_page',
            page: () => AddPage(imgPath: Get.arguments),
          ),
        ],
      ),
    );
  }
}
