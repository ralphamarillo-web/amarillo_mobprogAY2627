import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

// Network image if the path starts with http, asset image otherwise.
// Shows a fallback when the path is empty or the image fails to load.
Widget buildImage(String? path, {BoxFit fit = BoxFit.cover, Widget? fallback}) {
  final Widget placeholder =
      fallback ??
      Container(
        color: Colors.grey[300],
        child: const Center(
          child: Icon(Icons.image_not_supported, color: Colors.grey),
        ),
      );
  final String value = (path ?? '').trim();

  if (value.isEmpty) return placeholder;

  if (value.startsWith('http')) {
    return Image.network(
      value,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
  return Image.asset(
    value,
    fit: fit,
    width: double.infinity,
    height: double.infinity,
    errorBuilder: (context, error, stackTrace) => placeholder,
  );
}

// Round profile picture that handles network, asset, and empty values.
Widget buildAvatar(String? path, double size) {
  return ClipOval(
    child: SizedBox(
      width: size,
      height: size,
      child: buildImage(
        path,
        fallback: Container(
          color: Colors.grey[300],
          child: Icon(Icons.person, size: size * 0.7, color: Colors.grey[700]),
        ),
      ),
    ),
  );
}

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  buildAvatar(profileImageUrl, ScreenUtil().setSp(36)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),
              // Post Content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              imageUrl.trim().isNotEmpty
                  ? SizedBox(
                      width: double.infinity,
                      height: ScreenUtil().setHeight(250),
                      child: buildImage(imageUrl),
                    )
                  : SizedBox(height: ScreenUtil().setHeight(1)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      print('Liked');
                    },
                    icon: Icon(
                      Icons.thumb_up_outlined,
                      color: Colors.grey.shade700,
                    ),
                    label: CustomText(
                      text: '$numOfLikes',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.grey.shade700,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.redo, color: Colors.grey.shade700),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  buildAvatar(profileImageUrl, ScreenUtil().setSp(24)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
