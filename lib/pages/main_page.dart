import 'package:flutter/material.dart';
import 'home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int selectedIndex = 0;

  final List pages = [

    const HomePage(),

    const Center(
      child: Text(
        "Favorite Page ❤️",
        style: TextStyle(fontSize: 22),
      ),
    ),

    const Center(
      child: Text(
        "Cart Page 🛒",
        style: TextStyle(fontSize: 22),
      ),
    ),

    const Center(
      child: Text(
        "Notification Page 🔔",
        style: TextStyle(fontSize: 22),
      ),
    ),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,

        onTap: (index){

          setState(() {

            selectedIndex = index;

          });

        },

        selectedItemColor: Colors.orange,

        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Love",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notif",
          ),

        ],

      ),

    );

  }

}