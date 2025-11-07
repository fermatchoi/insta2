import 'package:flutter/material.dart';
import 'package:insta2/widget/profile_body.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _appbar(),
            ProfileBody(),
          ],
        ),
      ),
    );
  }
  Row _appbar() {
    return Row(
          children: [
            SizedBox(
              width: 40,
            ),
            Expanded(child: Text('the cococo',
            textAlign: TextAlign.center)),
            IconButton(onPressed: (){},
                icon: Icon(Icons.menu))
          ],
        );
  }
}
