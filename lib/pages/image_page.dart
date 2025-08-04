import 'package:clasergy/components/item_detail.dart';
import 'package:clasergy/controllers/record_controller.dart';
import 'package:clasergy/models/record_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class ImagePage extends StatelessWidget {
  final Record item;
  final recordController = Get.find<RecordController>(tag: 'record');

  ImagePage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final fromToday = Get.parameters['from_today'] == '1';
    return Scaffold(
      body: PhotoView(
        imageProvider: Image.asset(item.imgUrl).image,
        initialScale: PhotoViewComputedScale.contained,
        minScale: PhotoViewComputedScale.contained,
        maxScale: PhotoViewComputedScale.contained * 3,
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 36.w,
        children: [
          if (!fromToday)
            FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                  constraints: BoxConstraints(maxHeight: 330.h),
                  context: context,
                  useSafeArea: true,
                  builder: (context) {
                    return Container(
                      padding: EdgeInsets.all(36.r),
                      child: ItemDetail(item: item),
                    );
                  },
                );
                HapticFeedback.mediumImpact();
              },
              child: Icon(Icons.more_horiz),
            ),
          FloatingActionButton(
            backgroundColor: ColorScheme.of(context).error,
            onPressed: () {
              HapticFeedback.mediumImpact();
              showDialog(
                context: context,
                builder: (_context) {
                  return AlertDialog(
                    title: Text('删除'),
                    content: Text('确定删除记录 ${item.title} 吗？'),
                    actions: [
                      FilledButton.tonal(
                        onPressed: () {
                          Navigator.pop(_context);
                        },
                        child: Text('取消'),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: ColorScheme.of(_context).error,
                        ),
                        onPressed: () {
                          Navigator.pop(_context);
                          RecordModel().delete(item.id!).then((success) {
                            recordController.refreshRecordList();
                            Navigator.pop(context);
                          });
                        },
                        child: Text('删除'),
                      ),
                    ],
                  );
                },
              );
            },
            child: Icon(Icons.delete, color: ColorScheme.of(context).surface),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
