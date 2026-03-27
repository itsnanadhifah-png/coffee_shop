import 'package:flutter/material.dart';
import '../model/coffee.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedIndex = 0;

  final List<String> categories = [
    "Cappuccino",
    "Macchiato",
    "Latte",
    "Americano"
  ];

  final List<Coffee> coffeeList = [
    Coffee(name: "Cappuccino", price: "\$4.53", image: "assets/image/coffee1.jpg"),
    Coffee(name: "Latte", price: "\$3.90", image: "assets/image/coffee2.jpg"),
    Coffee(name: "Espresso", price: "\$4.10", image: "assets/image/coffee3.jpg"),
    Coffee(name: "Americano", price: "\$3.50", image: "assets/image/coffee4.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // SEARCH + PROFILE
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [

                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search coffee...",
                          border: InputBorder.none,
                          icon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  const CircleAvatar(
                    backgroundImage: AssetImage("assets/image/coffee5.jpg"),
                  )

                ],
              ),
            ),

            // CATEGORIES
            SizedBox(
              height: 40,

              child: ListView.builder(

                scrollDirection: Axis.horizontal,

                itemCount: categories.length,

                itemBuilder: (context, index) {

                  final isSelected = selectedIndex == index;

                  return GestureDetector(

                    onTap: () {

                      setState(() {

                        selectedIndex = index;

                      });

                    },

                    child: Container(

                      margin: const EdgeInsets.symmetric(horizontal: 10),

                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      decoration: BoxDecoration(

                        color: isSelected ? Colors.brown : Colors.white,

                        borderRadius: BorderRadius.circular(20),

                      ),

                      alignment: Alignment.center,

                      child: Text(

                        categories[index],

                        style: TextStyle(

                          color: isSelected ? Colors.white : Colors.black,

                        ),

                      ),

                    ),

                  );

                },

              ),

            ),

            const SizedBox(height: 20),

            // GRID COFFEE
            Expanded(

              child: GridView.builder(

                padding: const EdgeInsets.all(16),

                itemCount: coffeeList.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(

                  crossAxisCount: 2,

                  childAspectRatio: 0.65,

                  crossAxisSpacing: 15,

                  mainAxisSpacing: 15,

                ),

                itemBuilder: (context, index) {

                  final coffee = coffeeList[index];

                  return Container(

                    decoration: BoxDecoration(

                      borderRadius: BorderRadius.circular(20),

                      color: Colors.white,

                      boxShadow: [

                        BoxShadow(

                          blurRadius: 10,

                          color: Colors.grey.shade300,

                        )

                      ],

                    ),

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        // IMAGE
                        ClipRRect(

                          borderRadius: const BorderRadius.vertical(

                            top: Radius.circular(20),

                          ),

                          child: Image.asset(

                            coffee.image,

                            height: 120,

                            width: double.infinity,

                            fit: BoxFit.cover,

                          ),

                        ),

                        const SizedBox(height: 8),

                        Padding(

                          padding: const EdgeInsets.symmetric(horizontal: 10),

                          child: Column(

                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(

                                coffee.name,

                                style: const TextStyle(

                                  fontWeight: FontWeight.bold,

                                ),

                              ),

                              const SizedBox(height: 5),

                              const Row(

                                children: [

                                  Icon(

                                    Icons.star,

                                    color: Colors.orange,

                                    size: 16,

                                  ),

                                  Text(" 4.5"),

                                ],

                              ),

                            ],

                          ),

                        ),

                        const Spacer(),

                        Padding(

                          padding: const EdgeInsets.symmetric(

                            horizontal: 10,

                            vertical: 10,

                          ),

                          child: Row(

                            mainAxisAlignment:

                            MainAxisAlignment.spaceBetween,

                            children: [

                              Text(

                                coffee.price,

                                style: const TextStyle(

                                  fontWeight: FontWeight.bold,

                                ),

                              ),

                              // tombol +
                              GestureDetector(

                                onTap: () {

                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (_) => DetailPage(coffee: coffee),

                                    ),

                                  );

                                },

                                child: Container(

                                  padding: const EdgeInsets.all(6),

                                  decoration: BoxDecoration(

                                    color: Colors.orange,

                                    borderRadius:

                                    BorderRadius.circular(10),

                                  ),

                                  child: const Icon(

                                    Icons.add,

                                    color: Colors.white,

                                  ),

                                ),

                              ),

                            ],

                          ),

                        )

                      ],

                    ),

                  );

                },

              ),

            )

          ],

        ),

      ),

    );

  }

}