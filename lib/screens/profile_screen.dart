import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_image.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

// ===== Enhancement 5: PHOTOS DATA (asset paths or URLs) =====
const List<String> profilePhotos = [
  'assets/images/post1.jpg',
  'assets/images/profile_pic.jpg',
  'assets/images/post2.jpg',
  'https://i.redd.it/q4ehl4s08f7e1.jpeg',
  'assets/images/post3.jpg',
  'https://scontent.fmnl30-1.fna.fbcdn.net/v/t39.30808-6/481002182_952872083697918_106166882859697174_n.jpg?stp=dst-jpg_tt6&cstp=mx720x915&ctp=s640x640&_nc_cat=100&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeFcchd5Ymeh0ApGoppzVxgo9yEcThfBmXP3IRxOF8GZc7c_LrZMV5j4VU2455tI-Ck&_nc_ohc=mJIYS8Fcxp0Q7kNvwFpgq8Z&_nc_oc=AdpIT7hQ-mgkIjxEBD1steyk2dAq0fMczTaeEHVW5jkzGQ6ukLcJGeXfkNUsu2khmfk&_nc_zt=23&_nc_ht=scontent.fmnl30-1.fna&_nc_gid=OmVcpBuYN1vUyMES9GRFXA&_nc_ss=7b3a8&oh=00_AQVFAXvu0gX2DozotN5fVzMJOmOrZofQHhnYVWybpo9vPw&oe=6B25F507',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Enhancement 2: one "count label" pair (e.g. 2.4K followers)
  Widget _stat(String count, String label) {
    return Row(
      children: [
        CustomText(
          text: count,
          fontSize: ScreenUtil().setSp(15),
          color: FB_TEXT_COLOR_WHITE,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(5)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: FB_SECONDARY,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_BACKGROUND,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Cover photo + profile picture -----
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Enhancement 1: cover (asset/network + fallback)
                SizedBox(
                  height: ScreenUtil().setHeight(200),
                  width: double.infinity,
                  child: CustomImage(
                    source: PROFILE_COVER,
                    fit: BoxFit.cover,
                    fallback: Container(color: FB_SURFACE),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Enhancement 1: avatar (asset/network + fallback)
                      CircleAvatar(
                        radius: 54,
                        backgroundColor: FB_BACKGROUND,
                        child: const CustomAvatar(
                          source: PROFILE_AVATAR,
                          radius: 50,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: FB_SURFACE,
                          child: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: FB_TEXT_COLOR_WHITE,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(55)),

            // ----- Name, followers/following, buttons -----
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Enhancement 1: profile name
                  CustomText(
                    text: PROFILE_NAME,
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenUtil().setSp(20),
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),

                  // Enhancement 2: number of followers and following
                  Row(
                    children: [
                      _stat(PROFILE_FOLLOWERS, 'followers'),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Icon(
                        Icons.circle,
                        size: ScreenUtil().setSp(5),
                        color: FB_SECONDARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      _stat(PROFILE_FOLLOWING, 'following'),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomButton(buttonName: 'Follow', onPressed: () {}),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonName: 'Message',
                        onPressed: () {},
                        buttonType: 'outlined',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),

            // ----- Tabs -----
            TabBar(
              controller: _tabController,
              indicatorColor: FB_PRIMARY,
              dividerColor: FB_SURFACE,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: ScreenUtil().setSp(15),
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: ScreenUtil().setSp(15),
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: ScreenUtil().setSp(15),
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                ),
              ],
            ),

            // Shows only the selected tab, sized to its content
            AnimatedBuilder(
              animation: _tabController,
              builder: (context, _) {
                switch (_tabController.index) {
                  case 0:
                    return _posts();
                  case 1:
                    return _about();
                  default:
                    return _photos();
                }
              },
            ),
            SizedBox(height: ScreenUtil().setHeight(20)),
          ],
        ),
      ),
    );
  }

  // ===== Enhancement 3: WALL POSTS (reuses PostCard, formerly NewsFeedCard) =====
  Widget _posts() {
    return Column(
      children: [
        // text only
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'This ZuckFree app is krazyyyy!!! I can do anything here without getting zucked! #fuckfacebook #freepalestine #notoaislop',
          numOfLikes: 24,
          date: 'December 15',
          profileImageUrl: PROFILE_AVATAR,
        ),
        // network image
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'Doomsday in two days!!! Peter Parker dont die plssssss',
          numOfLikes: 58,
          date: 'December 14',
          imageUrl: 'https://i.redd.it/q4ehl4s08f7e1.jpeg',
          profileImageUrl: PROFILE_AVATAR,
        ),
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'tagal magpasko huhu',
          numOfLikes: 58,
          date: 'December 8',
          imageUrl: 'https://scontent.fmnl30-1.fna.fbcdn.net/v/t39.30808-6/481002182_952872083697918_106166882859697174_n.jpg?stp=dst-jpg_tt6&cstp=mx720x915&ctp=s640x640&_nc_cat=100&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=aa7b47&_nc_eui2=AeFcchd5Ymeh0ApGoppzVxgo9yEcThfBmXP3IRxOF8GZc7c_LrZMV5j4VU2455tI-Ck&_nc_ohc=mJIYS8Fcxp0Q7kNvwFpgq8Z&_nc_oc=AdpIT7hQ-mgkIjxEBD1steyk2dAq0fMczTaeEHVW5jkzGQ6ukLcJGeXfkNUsu2khmfk&_nc_zt=23&_nc_ht=scontent.fmnl30-1.fna&_nc_gid=OmVcpBuYN1vUyMES9GRFXA&_nc_ss=7b3a8&oh=00_AQVFAXvu0gX2DozotN5fVzMJOmOrZofQHhnYVWybpo9vPw&oe=6B25F507',
          profileImageUrl: PROFILE_AVATAR,
        ),
        // asset image
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'Arms pump hell yea',
          numOfLikes: 312,
          date: 'November 28',
          imageUrl: 'assets/images/post2.jpg',
          profileImageUrl: PROFILE_AVATAR,
        ),
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'May nakatabi akong celebrity sa open play kanina OMG!!!',
          numOfLikes: 87,
          date: 'November 15',
          imageUrl: 'assets/images/post3.jpg',
          profileImageUrl: PROFILE_AVATAR,
        ),
      ],
    );
  }

  // ===== Enhancement 4: ABOUT TAB (edit these to your own details) =====
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works at',
          post: 'Discord',
          description: 'Part-time discord mod with hobbies',
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRdjFMZ5iUZIOOpSCy2d5Z6WrT_sPgAguuxwlztP6QrSbFeSSENyjezolq_ammGz0W-XOa6iNYTjUEWEyOVlW0mC9IEUvtuxaC0rYWOc4&s=10',
          showMore: false,
        ),
        CustomInformation(
          name: 'Studies at',
          post: 'National University Manila',
          description: 'BSIT - Mobile and Web Applications',
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRleL8Q5_any7BOIZ1AktT8SRchT-hHgeSS0upPLtfn41ggSZBaSoVSxyZ8&s=10',
          showMore: false,
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Sampaloc, Manila',
          description: 'Philippines',
          icon: Icon(Icons.home, size: ScreenUtil().setSp(35)),
          showMore: false,
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Gym, Pickleball, IG Reels',
          description: 'I love dogs and I drink matcha',
          icon: Icon(Icons.fitness_center, size: ScreenUtil().setSp(35)),
          showMore: false,
        ),
        CustomInformation(
          name: 'Joined',
          post: 'ZuckFree',
          description: 'November 2026',
          icon: Icon(Icons.calendar_today, size: ScreenUtil().setSp(35)),
          showMore: false,
        ),
      ],
    );
  }

  // ===== Enhancement 5: PHOTOS TAB (GridView.count) =====
  Widget _photos() {
    return GridView.count(
      primary: false,
      shrinkWrap: true, // size to its content inside the scroll view
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(20)),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: profilePhotos
          .map(
            (photo) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomImage(
                source: photo, // asset or network, with fallback
                fit: BoxFit.cover,
                fallback: Container(
                  color: FB_SURFACE,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: FB_SECONDARY,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}