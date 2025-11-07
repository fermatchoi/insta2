import 'package:flutter/material.dart';

import '../constants/common_size.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [  _username(),
                _userbio(),
                _editProfileBtn(),
              Row(
                children: [
                  Expanded(
                    child: IconButton(icon:Icon(Icons.grid_4x4, color: Colors.black87),
                      onPressed: (){},),
                  ),
                  Expanded(
                    child: IconButton(icon:Icon(Icons.save, color: Colors.black87),
                      onPressed: (){},),
                  ),
                ],
              )],
            ),
          )
        ],
      ),
    );
  }
  Padding _editProfileBtn() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: common_gap, vertical: comomon_xxs_gap),
      child: SizedBox(
        height: 24,
        child: OutlinedButton(
          onPressed: (){},
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: Colors.black87,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(comomon_xxs_gap)
            ),
          ) ,
          child: Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.bold),),
        ),
      ),
    );
  }
  Widget _username(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: comomon_xxs_gap, vertical: comomon_xxs_gap),
      child: Text('username',
        style: TextStyle(fontWeight: FontWeight.bold),),
    );
  }

  Widget _userbio(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: comomon_xxs_gap, vertical: comomon_xxs_gap),
      child: Text('this is what I believe',
        style: TextStyle(fontWeight: FontWeight.w400),),
    );
  }
}
