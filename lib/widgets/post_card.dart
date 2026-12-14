import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_image.dart';
import 'custom_text.dart';

// Reusable widget for post action buttons
class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: FB_DARK_PRIMARY,
        size: ScreenUtil().setSp(18),
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }
}

// ===== Enhancement 3: formerly NewsFeedCard, now reused as PostCard =====
// Used by the newsfeed AND by the profile "Posts" tab (wall posts).
class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;        // Enhancement 1: asset path or network URL
  final String? profileImageUrl; // Enhancement 1: asset path or network URL

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    // Show the image block if flagged OR if an image value was provided.
    final bool showImage =
        hasImage || (imageUrl != null && imageUrl!.trim().isNotEmpty);

    return Card(
      color: FB_SURFACE, surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Profile and Post Information
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // Enhancement 1: Profile Avatar (asset/network + fallback)
                    CustomAvatar(
                      source: profileImageUrl,
                      radius: ScreenUtil().setSp(20),
                    ),
                    SizedBox(
                      width: ScreenUtil().setWidth(10),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: FB_SECONDARY,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(3),
                            ),
                            Icon(
                              Icons.public,
                              color: FB_SECONDARY,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),

            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: FB_TEXT_COLOR_WHITE,
            ),

            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),

            // Enhancement 1: Post image (asset/network). Empty value or a
            // failed load falls back to the placeholder box.
            if (showImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomImage(
                  source: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  fallback: const _ImagePlaceholder(),
                ),
              ),

            // Widget-Based Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PostActionButton(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  onPressed: () {
                    debugPrint('Liked');
                  },
                ),
                PostActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onPressed: () {
                    debugPrint('Comment');
                  },
                ),
                PostActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onPressed: () {
                    debugPrint('Share');
                  },
                ),
              ],
            ),

            // Comment Section
            Row(
              children: [
                CustomAvatar(
                  source: profileImageUrl,
                  radius: ScreenUtil().setSp(15),
                ),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(35),
                    decoration: BoxDecoration(
                      color: FB_BACKGROUND,
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(20),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: FB_SECONDARY,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),

            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: FB_TEXT_COLOR_WHITE,
            ),
          ],
        ),
      ),
    );
  }
}

// Enhancement 1: fallback shown when a post image is empty or fails to load
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FB_BACKGROUND,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_outlined,
              size: ScreenUtil().setSp(45),
              color: FB_SECONDARY,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: 'Image Placeholder',
              fontSize: ScreenUtil().setSp(12),
              color: FB_SECONDARY,
            ),
          ],
        ),
      ),
    );
  }
}