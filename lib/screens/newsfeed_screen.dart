import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

// ===== POST DATA =====
class PostData {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;        // Enhancement 1: asset path or network URL
  final String? profileImageUrl; // Enhancement 1: asset path or network URL

  const PostData({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
  });
}

const List<PostData> postList = [
  PostData(userName: 'Zero The Dog', postContent: 'Waiting for my bum owner to take me to the groomer. Boutta get a fire ahh cut!!!', date: 'December 15', numOfLikes: 200, hasImage: true, imageUrl: 'assets/images/post1.jpg'),
  PostData(userName: PROFILE_NAME, postContent: 'This ZuckFree app is krazyyyy!!! I can do anything here without getting zucked! #fuckfacebook #freepalestine #notoaislop', date: 'December 15', numOfLikes: 24),
  PostData(userName: PROFILE_NAME, postContent: 'Doomsday in two days!!! Peter Parker dont die plssssss', date: 'December 14', numOfLikes: 67, hasImage: true, imageUrl: 'https://i.redd.it/q4ehl4s08f7e1.jpeg'),
  PostData(userName: PROFILE_NAME, postContent: 'Arms pump hell yea', date: 'November 28', numOfLikes: 312, hasImage: true, imageUrl: 'assets/images/post2.jpg', profileImageUrl: PROFILE_AVATAR),
  PostData(userName: PROFILE_NAME, postContent: 'May nakatabi akong celebrity sa open play kanina OMG!!!', date: 'November 15', numOfLikes: 87, hasImage: true, imageUrl: 'assets/images/post3.jpg', profileImageUrl: PROFILE_AVATAR),
  PostData(userName: 'Jose Dela Cruz', postContent: 'Anyone have notes for Mobile Programming? Pa-share naman, thanks!', date: 'November 20', numOfLikes: 45),
  // network image example
  PostData(userName: 'Angela Reyes', postContent: 'Our team won 2nd place at the hackathon! Thank you everyone!', date: 'November 15', numOfLikes: 312, hasImage: true, imageUrl: 'https://en.meming.world/images/en/4/4b/Shocked_Black_Guy.jpg'),
  PostData(userName: 'Mark Villanueva', postContent: 'Reminder: submission of requirements is until Friday.', date: 'November 9', numOfLikes: 15),
  PostData(userName: 'Sofia Garcia', postContent: 'Happy Halloween, everyone! Stay safe and enjoy the break.', date: 'October 30', numOfLikes: 128),
  // hasImage but no URL -> shows the fallback placeholder
  PostData(userName: 'Paolo Mendoza', postContent: 'Sunset after a long day of coding at the campus.', date: 'October 24', numOfLikes: 56, hasImage: true),
  PostData(userName: 'Kristine Bautista', postContent: 'Throwback to our org\'s General Assembly. Ang saya!', date: 'October 18', numOfLikes: 540, hasImage: true),
  PostData(userName: 'Daniel Cruz', postContent: 'Good morning! Time to start the week strong.', date: 'October 5', numOfLikes: 9),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: postList.length,
      itemBuilder: (context, index) {
        final post = postList[index];
        return PostCard(
          userName: post.userName,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImage,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
        );
      },
    );
  }
}