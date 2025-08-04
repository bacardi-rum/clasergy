import 'dart:io';

import 'package:clasergy/controllers/profile_controller.dart';
import 'package:clasergy/views/today_view.dart';
import 'package:clasergy/views/profile_view.dart';
import 'package:clasergy/views/album_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

const _destinations = [
  NavigationDestination(icon: Icon(Icons.today), label: '今日'),
  NavigationDestination(icon: Icon(Icons.photo_album), label: '相册'),
  NavigationDestination(icon: Icon(Icons.person), label: '我的'),
];

class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<StatefulWidget> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
          HapticFeedback.mediumImpact();
        },
        selectedIndex: _currentIndex,
        destinations: _destinations,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: const [TodayView(), AlbumView(), ProfileView()][_currentIndex],
        ),
      ),
      floatingActionButton:
          _currentIndex < _destinations.length - 1
              ? FloatingActionButton(
                onPressed: () {
                  ImagePicker()
                      .pickImage(source: ImageSource.gallery)
                      .then((file) {
                        if (file != null) {
                          Get.toNamed('/add_page', arguments: file.path);
                        }
                      })
                      .catchError((err) {});
                },
                tooltip: 'Add New',
                child: Icon(Icons.add),
              )
              : null,
    );
  }
}
