import 'dart:io';

import 'package:clasergy/controllers/record_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:moon_design/moon_design.dart';

class AlbumView extends StatefulWidget {
  const AlbumView({super.key});

  @override
  State<StatefulWidget> createState() => _AlbumViewState();
}

class _AlbumViewState extends State<AlbumView> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final recordController = Get.find<RecordController>(tag: 'record');

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    recordController.refreshRecordList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Column(
        children: [
          MoonFormTextInput(
            focusNode: _focusNode,
            controller: _textController,
            textInputSize: MoonTextInputSize.lg,
            leading: const Icon(Icons.search),
            borderRadius: BorderRadius.circular(24.r),
            activeBorderColor: ColorScheme.of(context).primary,
            onTapOutside: (event) => _focusNode.unfocus(),
            hintText: '时间、课程、教练、场馆',
            onSubmitted: (String value) {
              recordController.filter = value;
            },
          ),
          SizedBox(height: 18.h),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(bottom: 18.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Obx(
                () =>
                    recordController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : recordController.filteredRecords.isNotEmpty
                        ? GridView.count(
                          mainAxisSpacing: 6.w,
                          crossAxisSpacing: 6.h,
                          crossAxisCount: 3,
                          children:
                              recordController.filteredRecords
                                  .map(
                                    (record) => GestureDetector(
                                      onTap: () {
                                        Get.toNamed(
                                          '/image_page',
                                          arguments: record,
                                        );
                                      },
                                      child: Image.file(
                                        File(record.imgUrl),
                                        fit: BoxFit.cover,
                                        alignment: Alignment.topCenter,
                                      ),
                                    ),
                                  )
                                  .toList(),
                        )
                        : const Center(child: Text('暂无数据')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
