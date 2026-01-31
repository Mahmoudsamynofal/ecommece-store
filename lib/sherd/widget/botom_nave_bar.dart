// ignore_for_file: non_constant_identifier_names

import 'package:electronic_app/screen/pages/import_pages.dart';
import 'package:flutter/cupertino.dart';

// ignore: must_be_immutable
class BottomNaveBars extends StatelessWidget {
  BottomNaveBars({super.key, this.SelectedItemColor});
  static int index = 0;
  Color? SelectedItemColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: BottomNavigationBar(
        backgroundColor: white,
        selectedItemColor: SelectedItemColor ?? black,
        unselectedItemColor: grey,
        currentIndex: index,
        iconSize: 30,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.house), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.profile_circled),
            label: "profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.shopping_cart),
            label: "Shopping",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: "Menu",
          ),
        ],
        onTap: (value) {
          if (value == 0) {
            index = 0;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          } else if (value == 1) {
            index = 1;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          } else if (value == 2) {
            index = 2;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ShopingScreen()),
            );
          } else if (value == 3) {
            index = 3;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MenueScreen()),
            );
          }
        },
      ),
    );
  }
}
