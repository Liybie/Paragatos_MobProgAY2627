import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_button.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImage;

  ImageProvider<Object> _imageProvider(String path) {
    return path.startsWith('http') ? NetworkImage(path) : AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: '$post\n$description',
                date: '',
                profileImageUrl: profileImage ?? '',
              ),
            ),
          );
        },
        child: Row(
          children: [
            profileImage == null || profileImage!.isEmpty
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    child: Icon(Icons.person, size: ScreenUtil().setSp(35)),
                  )
                : CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundImage: _imageProvider(profileImage!),
                  ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
