import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  final imageUrl = "https://avatars.githubusercontent.com/u/105586863?v=4";
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 23, 145, 161),
              ),
              accountName: Text("Rahul"),
              accountEmail: Text("rahul@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
          ),
          ListTile(
            leading: Icon(CupertinoIcons.home),
            title: Text('Home',
                style: TextStyle(
                  fontSize: 16,
                )),
            
            onTap: () {
              // Handle Home tap
            },
          ),
          ListTile(
            leading: Icon(CupertinoIcons.settings),
            title: Text('Settings'),
            onTap: () {
              // Handle Settings tap
            },
          ),
          ListTile(
            leading: Icon(CupertinoIcons.profile_circled),
            title: Text('Profile'),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.arrow_right_square),
            title: Text('Logout'),
            onTap: () {
              Navigator.pushNamed(context, "/login");
            },
          ),
        ],
      ),
    );
  }
}
