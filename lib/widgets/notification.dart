import 'package:romano_mobprog/widgets/custom_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date
  });

  final String name;
  final String post;
  final String description;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          Icon(
            Icons.person,
            size: ScreenUtil().setSp(50),
          ),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: FB_TEXT_COLOR_WHITE,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Posted: $post',
                fontSize: ScreenUtil().setSp(13),
                color: FB_TEXT_COLOR_WHITE,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: FB_TEXT_COLOR_WHITE,
                fontStyle: FontStyle.italic,
              ),
              CustomText(
                text: date,
                fontSize: ScreenUtil().setSp(12),
                color: FB_SECONDARY,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}