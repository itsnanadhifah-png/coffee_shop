import 'package:flutter/material.dart';
import '../model/coffee.dart';

class DetailPage extends StatefulWidget {
  final Coffee coffee;

  const DetailPage({super.key, required this.coffee});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  int quantity = 1;
  int selectedSize = 1;

  final List<String> sizes = ["S", "M", "L"];

  double getSizePrice() {
    if (selectedSize == 0) {
      return 0; // S
    } else if (selectedSize == 1) {
      return 1; // M
    } else {
      return 2; // L
    }
  }

  // hitung total harga
  double getTotalPrice() {
    String priceString =
    widget.coffee.price.replaceAll("\$", "");

    double basePrice =
    double.parse(priceString);

    double finalPrice =
        basePrice + getSizePrice();

    return finalPrice * quantity;
  }

  @override
  Widget build(BuildContext context) {

    final coffee = widget.coffee;

    return Scaffold(

      body: Column(

        children: [

          // IMAGE
          Stack(

            children: [

              Hero(

                tag: coffee.image,

                child: Image.asset(

                  coffee.image,

                  height: 300,

                  width: double.infinity,

                  fit: BoxFit.cover,

                ),

              ),

              Positioned(

                top: 40,

                left: 10,

                child: IconButton(

                  icon: const Icon(

                    Icons.arrow_back,

                    color: Colors.white,

                  ),

                  onPressed: () {

                    Navigator.pop(context);

                  },

                ),

              ),

            ],

          ),

          Expanded(

            child: Padding(

              padding: const EdgeInsets.all(16),

              child: Column(

                crossAxisAlignment:

                CrossAxisAlignment.start,

                children: [

                  Text(

                    coffee.name,

                    style: const TextStyle(

                      fontSize: 24,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Delicious coffee with smooth taste ☕",

                  ),

                  const SizedBox(height: 20),

                  // SIZE
                  const Text("Size"),

                  const SizedBox(height: 10),

                  Row(

                    children: List.generate(

                      sizes.length,

                          (index) {

                        final isSelected =
                            selectedSize == index;

                        return GestureDetector(

                          onTap: () {

                            setState(() {

                              selectedSize = index;

                            });

                          },

                          child: Container(

                            margin: const EdgeInsets.only(

                              right: 10,

                            ),

                            padding:

                            const EdgeInsets.all(12),

                            decoration: BoxDecoration(

                              color: isSelected
                                  ? Colors.orange
                                  : Colors.grey[200],

                              borderRadius:
                              BorderRadius.circular(10),

                            ),

                            child: Text(

                              sizes[index],

                              style: TextStyle(

                                color: isSelected
                                    ? Colors.white
                                    : Colors.black,

                              ),

                            ),

                          ),

                        );

                      },

                    ),

                  ),

                  const SizedBox(height: 20),

                  // QUANTITY
                  const Text("Quantity"),

                  const SizedBox(height: 10),

                  Row(

                    children: [

                      IconButton(

                        onPressed: () {

                          if (quantity > 1) {

                            setState(() {

                              quantity--;

                            });

                          }

                        },

                        icon: const Icon(Icons.remove),

                      ),

                      Text(quantity.toString()),

                      IconButton(

                        onPressed: () {

                          setState(() {

                            quantity++;

                          });

                        },

                        icon: const Icon(Icons.add),

                      ),

                    ],

                  ),

                  const Spacer(),

                  // PRICE
                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(

                        "\$${getTotalPrice().toStringAsFixed(2)}",

                        style: const TextStyle(

                          fontSize: 22,

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                      ElevatedButton(

                        style:

                        ElevatedButton.styleFrom(

                          backgroundColor:
                          Colors.orange,

                          padding:
                          const EdgeInsets.symmetric(

                            horizontal: 30,

                            vertical: 15,

                          ),

                          shape:

                          RoundedRectangleBorder(

                            borderRadius:
                            BorderRadius.circular(20),

                          ),

                        ),

                        onPressed: () {},

                        child: const Text("Buy Now"),

                      )

                    ],

                  )

                ],

              ),

            ),

          )

        ],

      ),

    );

  }

}