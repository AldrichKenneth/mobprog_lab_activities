import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_image.dart';
import 'custom_text.dart';

// Used by the Notifications list and by the profile About tab.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date,
    this.imageUrl,
    this.icon,
    this.showMore = true,
  });

  final String name;
  final String post;
  final String description;
  final String? date;
  final String? imageUrl; // Enhancement 1: asset path or network URL
  final Widget? icon;     // shown when there is no image (or it fails to load)
  final bool showMore;

  // Enhancement 1: image/icon with fallback
  Widget _leading() {
    final double size = ScreenUtil().setSp(50);
    final Widget fallback = icon ?? Icon(Icons.person, size: size);

    final Widget content = (imageUrl == null || imageUrl!.trim().isEmpty)
        ? fallback
        : ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CustomImage(
              source: imageUrl,
              width: size,
              height: size,
              fallback: fallback,
            ),
          );

    return SizedBox(
      width: size,
      height: size,
      child: Center(child: content),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: FB_TEXT_COLOR_WHITE,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: FB_TEXT_COLOR_WHITE,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: FB_TEXT_COLOR_WHITE,
                  fontStyle: FontStyle.italic,
                ),
                if (date != null && date!.trim().isNotEmpty)
                  CustomText(
                    text: date!,
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_SECONDARY,
                  ),
              ],
            ),
          ),
          if (showMore) const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}