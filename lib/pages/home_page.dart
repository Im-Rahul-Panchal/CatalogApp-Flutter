import "package:Catalog_App/widgets/drawer.dart";
import "package:flutter/material.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    int days = 30;
    String projectName = "my Catalog App";

    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: const Color.fromARGB(255, 23, 145, 161),
      ),
      body: Center(
        child: Container(
          child: Text(
            "Welcome to $projectName for $days minutes",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      drawer: MyDrawer()
    );
  }
}
