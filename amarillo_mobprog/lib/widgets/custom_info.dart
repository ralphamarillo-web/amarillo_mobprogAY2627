import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon,
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.imageUrl = '',
    this.numOfLikes = 0,
  });

  final String name;
  final String post;
  final String description;
  final Widget? icon;
  final String profileImageUrl;
  final bool atProfile;
  final String date;
  final String imageUrl;
  final int numOfLikes;

  Widget _leading() {
    if (profileImageUrl.trim().isEmpty) {
      return icon ?? const Icon(Icons.person);
    }
    return buildAvatar(profileImageUrl, ScreenUtil().setSp(30));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfile) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: description,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        },
        child: Row(
          children: [
            _leading(),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                if (date.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
                  ),
                ],
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
