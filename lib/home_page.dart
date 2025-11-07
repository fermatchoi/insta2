import 'package:flutter/material.dart';
import 'package:insta2/screens/feed_screen.dart';
import 'package:insta2/screens/profile_screen.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<BottomNavigationBarItem>btmNavItems =[
    BottomNavigationBarItem(icon: Icon(Icons.home),label:"home" ),
    BottomNavigationBarItem(icon: Icon(Icons.search),label:"home" ),
    BottomNavigationBarItem(icon: Icon(Icons.add),label:"home" ),
    BottomNavigationBarItem(icon: Icon(Icons.healing),label:"home" ),
    BottomNavigationBarItem(icon: Icon(Icons.account_circle),label:"home" ),
  ];

  int _selectedIndex = 0;

  static List<Widget>_screens = <Widget>[
    FeedScreen(),
    Container(color: Colors.amberAccent,),
    Container(color: Colors.blueAccent,),
    Container(color: Colors.greenAccent,),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: btmNavItems,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: _onBtmItemClick,
      ),
    );
  }

  void _onBtmItemClick(int index){
   setState(() {
     _selectedIndex = index;
   });
  }
}
