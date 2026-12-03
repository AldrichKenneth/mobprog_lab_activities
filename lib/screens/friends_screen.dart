import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/friend_tile.dart';
import '../constants.dart';

// ===== FRIENDS DATA =====
class FriendData {
  final String name;
  final int mutualFriends;

  const FriendData({required this.name, required this.mutualFriends});
}

const List<FriendData> friendList = [
  FriendData(name: 'Maria Santos', mutualFriends: 24),
  FriendData(name: 'Roben Juanatas', mutualFriends: 58),
  FriendData(name: 'Cyrus Robles', mutualFriends: 12),
  FriendData(name: 'Angela Reyes', mutualFriends: 31),
  FriendData(name: 'Jose Dela Cruz', mutualFriends: 7),
  FriendData(name: 'Sofia Garcia', mutualFriends: 45),
  FriendData(name: 'Mark Villanueva', mutualFriends: 19),
  FriendData(name: 'Paolo Mendoza', mutualFriends: 3),
  FriendData(name: 'Kristine Bautista', mutualFriends: 66),
  FriendData(name: 'Daniel Cruz', mutualFriends: 28),
];

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_BACKGROUND  ,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: friendList.length,
        separatorBuilder: (context, index) => const Divider(color: FB_SURFACE),
        itemBuilder: (context, index) {
          final friend = friendList[index];
          return FriendTile(
            name: friend.name,
            mutualFriends: friend.mutualFriends,
          );
        },
      ),
    );
  }
}