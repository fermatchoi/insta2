import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:insta2/widget/post.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CupertinoNavigationBar(
        leading: IconButton(onPressed: null, icon: Icon(CupertinoIcons.camera, color: Colors.black87,)),
        middle: Text('instagram', style: TextStyle(fontFamily: 'VeganStyle',color: Colors.black87),),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: null, icon: Icon(CupertinoIcons.camera, color: Colors.black87,))
          ],
        ),
      ),
      body: ListView.builder(itemBuilder: feedListBuilder, itemCount: 30,),
    );
  }
}

Widget feedListBuilder(BuildContext context, int index){
  return Post(index: index,);
}
