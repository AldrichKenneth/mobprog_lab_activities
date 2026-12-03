import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// ===== POST DATA =====
class PostData {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;

  const PostData({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imagePath,
  });
}

const List<PostData> postList = [
  PostData(userName: 'Zero The Dog', postContent: 'Waiting for my bum owner to take me to the groomer. Boutta get a fire ahh cut!!!', date: 'December 2', numOfLikes: 200, hasImage: true, imagePath: 'assets/images/post1.jpg'),
  PostData(userName: 'Kenneth Romano', postContent: 'Arms pump hell yea', date: 'November 15', numOfLikes: 312, hasImage: true, imagePath: 'assets/images/post2.jpg'),
  PostData(userName: 'Kenneth Romano', postContent: 'May nakatabi akong celebrity sa open play kanina OMG!!!', date: 'November 28', numOfLikes: 87, hasImage: true, imagePath: 'assets/images/post3.jpg'),
  PostData(userName: 'Jose Dela Cruz', postContent: 'Anyone have notes for Mobile Programming? Pa-share naman, thanks!', date: 'November 20', numOfLikes: 45),
  PostData(userName: 'Angela Reyes', postContent: 'Our team won 2nd place at the hackathon! Thank you everyone!', date: 'November 15', numOfLikes: 312, hasImage: true),
  PostData(userName: 'Mark Villanueva', postContent: 'Reminder: submission of requirements is until Friday.', date: 'November 9', numOfLikes: 15),
  PostData(userName: 'Sofia Garcia', postContent: 'Happy Halloween, everyone! Stay safe and enjoy the break.', date: 'October 30', numOfLikes: 128),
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
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImage,
          imagePath: post.imagePath,
        );
      },
    );
  }
}