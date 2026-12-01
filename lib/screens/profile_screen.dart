import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:diaz_mobprog/constants.dart';
import 'package:diaz_mobprog/widgets/custom_button.dart';
import 'package:diaz_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          SizedBox(
            height: ScreenUtil().setHeight(160),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/hehehe.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: ScreenUtil().setWidth(16),
                  bottom: ScreenUtil().setHeight(4),
                  child: CircleAvatar(
                    radius: ScreenUtil().setSp(45),
                    backgroundColor: fbTextColorWhite,
                    child: CircleAvatar(
                      radius: ScreenUtil().setSp(40),
                      backgroundImage: const AssetImage(
                        'assets/images/hehehe.jpg',
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: ScreenUtil().setWidth(14),
                  bottom: ScreenUtil().setHeight(12),
                  child: CircleAvatar(
                    radius: ScreenUtil().setSp(16),
                    backgroundColor: fbTextColorWhite,
                    child: Icon(
                      Icons.camera_alt,
                      size: ScreenUtil().setSp(18),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              ScreenUtil().setWidth(16),
              ScreenUtil().setHeight(10),
              ScreenUtil().setWidth(16),
              ScreenUtil().setHeight(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'VIN GASOLINE',
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(20),
                    fontWeight: FontWeight.bold,
                    color: fbDarkPrimary,
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(4)),
                Text(
                  '1M followers  ·  1 following',
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Follow',
                        icon: Icons.person_add,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(8)),
                    Expanded(
                      child: CustomButton(
                        text: 'Message',
                        icon: Icons.message,
                        onPressed: () {},
                        isPrimary: false,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          TabBar(
            labelColor: fbPrimary,
            unselectedLabelColor: fbDarkPrimary,
            indicatorColor: fbPrimary,
            tabs: const [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView(
                  padding: EdgeInsets.zero,
                  children: const [
                    PostCard(
                      userName: 'Test',
                      postContent: 'Test',
                      date: 'Just now',
                      numOfLikes: 0,
                      hasImage: false,
                    ),
                  ],
                ),
                Center(
                  child: Text(
                    'Profile information',
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(14),
                      color: fbDarkPrimary,
                    ),
                  ),
                ),
                GridView.count(
                  padding: EdgeInsets.all(ScreenUtil().setSp(8)),
                  crossAxisCount: 3,
                  mainAxisSpacing: ScreenUtil().setSp(4),
                  crossAxisSpacing: ScreenUtil().setSp(4),
                  children: List.generate(
                    6,
                    (index) => Image.asset(
                      'assets/images/hehehe.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
