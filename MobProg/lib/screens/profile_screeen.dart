import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://th.bing.com/th/id/OIP.a1veiIw_tkA8A_pB1hazQgHaG6?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://avatars.githubusercontent.com/u/162319950?v=4',
                          ),
                        ),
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
                      text: 'Paragatos Liybie',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '50M',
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
                          text: '1',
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
                        _profileButton('Follow'),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        _profileButton('Message', outlined: true),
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
                child: TabBarView(children: [_posts(), _about(), _photos()]),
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
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImage: 'https://avatars.githubusercontent.com/u/162319950?v=4',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          postImage: 'https://picsum.photos/id/237/600/400',
          profileImage: 'https://avatars.githubusercontent.com/u/162319950?v=4',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          postImage: 'assets/images/owl.jpg',
          profileImage: 'assets/images/owl.jpg',
        ),
         NewsFeedCard(
          userName: 'Paragatos',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Hello everyone! Starting the week strong.',
          numOfLikes: 100,
          date: 'November 20',
        ),
        NewsFeedCard(
          userName: 'Liybie Paragatos',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Spotted this owl sa tabe',
          numOfLikes: 200,
          hasImage: true,
          postImage: 'assets/images/owl.jpg',
          date: 'December 1',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'MOTO GP CHAMPION LEZGOOOO.',
          numOfLikes: 340,
          hasImage: true,
          postImage: 'assets/images/marc_marquez.png',
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Cutting yarn?.',
          numOfLikes: 340,
          hasImage: true,
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Bakal ako.',
          numOfLikes: 340,
          hasImage: true,
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Palabasin nyo na si Mikee',
          numOfLikes: 340,
          hasImage: true,
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Paragatos Liybie',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Cutting Wow.',
          numOfLikes: 340,
          hasImage: true,
          date: 'December 2',
        ),
          NewsFeedCard(
          userName: 'Liybie Paragatos',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'huh',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 1',
        ),
          NewsFeedCard(
          userName: 'Liybie Paragatos',
          profileImage: 'assets/images/Liybie.png',
          postContent: 'Spotted this owl again sa tabe',
          numOfLikes: 200,
          hasImage: true,
          postImage: 'assets/images/owl.jpg',
          date: 'December 1',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        _informationItem(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        _informationItem(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        _informationItem(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2001',
          icon: Icons.favorite,
        ),
      ],
    );
  }

  Widget _profileButton(String label, {bool outlined = false}) {
    final style =
        (outlined ? OutlinedButton.styleFrom : ElevatedButton.styleFrom)(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(30),
            vertical: ScreenUtil().setHeight(10),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        );
    final child = CustomText(
      text: label,
      fontSize: ScreenUtil().setSp(12),
      color: Colors.black,
    );

    return outlined
        ? OutlinedButton(onPressed: () {}, style: style, child: child)
        : ElevatedButton(onPressed: () {}, style: style, child: child);
  }

  Widget _informationItem({
    required String name,
    required String post,
    required String description,
    String? imageUrl,
    IconData? icon,
  }) {
    final ImageProvider<Object>? imageProvider = imageUrl == null
        ? null
        : imageUrl.startsWith('http')
        ? NetworkImage(imageUrl)
        : AssetImage(imageUrl);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(20),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(22),
            backgroundColor: Colors.grey[200],
            backgroundImage: imageProvider,
            child: icon == null ? null : Icon(icon, color: Colors.red),
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://picsum.photos/id/237/400/400',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/id/1025/400/400',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage('https://picsum.photos/id/1074/400/400'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
