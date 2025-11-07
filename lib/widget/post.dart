import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:insta2/constants/common_size.dart';
import 'package:insta2/widget/my_progress_indicator.dart';
import 'package:insta2/widget/rounded_avatar.dart';

import 'comment.dart';

class Post extends StatelessWidget {
  final int index;
  const Post({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _postHeader(),
        _postImage(),
        _postActions(),
        _postLikes(),
        _postCaption(),
      ],
    );

  }

  Widget _postCaption(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: common_gap, vertical: comomon_xxs_gap),
      child: Comment(showImage: false,
      username: 'Username1',
      text: 'I love you',
      ),
    );
  }

  Padding _postLikes() {
    return Padding(
        padding: const EdgeInsets.only(left: common_gap),
        child: Text('12000 likes', style: TextStyle(fontWeight: FontWeight.bold),),
      );
  }

  Row _postActions() {
    return Row(
        children: [
          IconButton(onPressed: null,
            icon: Icon(Icons.bookmark), color: Colors.black87,),
          IconButton(onPressed: null,
            icon: Icon(Icons.comment), color: Colors.black87,),
          IconButton(onPressed: null,
            icon: Icon(Icons.message), color: Colors.black87,),
          Spacer(),
          IconButton(onPressed: null,
            icon: Icon(Icons.favorite), color: Colors.black87,),
        ],
      );
  }

  CachedNetworkImage _postImage() {
    return CachedNetworkImage(
        imageUrl: 'https://picsum.photos/id/$index/200/200',
        placeholder: (BuildContext context, String url){
          return MyProgressIndicator(containerSize: 60);
        },
        imageBuilder: (BuildContext context, ImageProvider imageProvider){
          return AspectRatio(aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(image: imageProvider, fit: BoxFit.cover)
              ),
            ),);
        },
      );
  }
}



Widget  _postHeader(){
  return Row(
    children: [
      Padding(
        padding: const EdgeInsets.all(comomon_xxs_gap),
        child: RoundedAvatar(),
      ),
      Expanded(child: Text('username')),
      IconButton(onPressed: null,
          icon:Icon(Icons.more_horiz, color: Colors.black87,))
    ],
  );
}
