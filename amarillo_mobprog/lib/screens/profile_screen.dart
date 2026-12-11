import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String _fullName = 'Ralph Stephen E. Amarillo';
  final String _coverUrl = 'https://picsum.photos/id/1018/800/400';
  final String _profileUrl = 'assets/images/op1.png';

  final String _followers = '143';
  final String _following = '3';

  final List<String> _photos = [
    'https://picsum.photos/id/237/400/400',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1074/400/400',
    'https://picsum.photos/id/1018/400/400',
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: buildImage(_coverUrl),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        buildAvatar(_profileUrl, 100),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _fullName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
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
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photosTab()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: _fullName,
          postContent: 'Santa, alam mo na.',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/post11.jpg',
          profileImageUrl: _profileUrl,
        ),
        PostCard(
          userName: _fullName,
          postContent: 'me nung kami pa',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/post12.jpg',
          profileImageUrl: _profileUrl,
        ),
        PostCard(
          userName: _fullName,
          postContent: 'oshiii',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/post13.jpg',
          profileImageUrl: _profileUrl,
        ),
        PostCard(
          userName: _fullName,
          postContent: 'I love posting',
          numOfLikes: 0,
          date: 'October 11',
          imageUrl: 'assets/images/post14.jpg',
          profileImageUrl: _profileUrl,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'National University',
          description: 'Information Technology',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          atProfile: true,
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Sampaloc Manila',
          description: 'Mauban Quezon',
          icon: Icon(Icons.home, size: ScreenUtil().setSp(35)),
          atProfile: true,
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Online Games',
          description: 'I like shooting enemies and winning',
          profileImageUrl: 'https://picsum.photos/id/237/200/200',
          atProfile: true,
        ),
      ],
    );
  }

  Widget _photosTab() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: _photos
          .map(
            (photo) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: buildImage(photo),
            ),
          )
          .toList(),
    );
  }
}
