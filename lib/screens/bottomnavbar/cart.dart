import 'dart:ffi';

import 'package:final_project/screens/bottomnavbar/homemodel.dart';
import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final double price;
  final String imageUrl;
  int item;

  CartItem({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.item = 1,
  });
}

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<CartItem> books = [
    CartItem(
      name: 'Elon Musk',
      price: 55.28,
      imageUrl: 'assets/image/elon.png',
      item: 2,
    ),
    CartItem(
      name: 'Rich dad poor dad',
      price: 22.53,
      imageUrl: 'assets/image/poordad.png',
      item: 1,
    ),
  ];

  double shipping = 50;

  double get subTotal =>
      (books[0].price * books[0].item) + (books[1].price * books[1].item);

  double get total => subTotal + shipping;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 20,
            children: [
              book(
                books[0].name,
                books[0].price,
                books[0].imageUrl,
                books[0].item,
                () {
                  setState(() {
                    books[0].item++;
                  });
                },
                () {
                  if (books[0].item > 1) {
                    setState(() {
                      books[0].item--;
                    });
                  }
                },
              ),
              book(
                books[1].name,
                books[1].price,
                books[1].imageUrl,
                books[1].item,
                () {
                  setState(() {
                    books[1].item++;
                  });
                },
                () {
                  if (books[1].item > 1) {
                    setState(() {
                      books[0].item--;
                    });
                  }
                },
              ),
              SizedBox(height: 30),

              Row(
                children: [
                  Text(
                    "Sub-total",
                    style: TextStyle(color: Colors.grey[600], fontSize: 18),
                  ),
                  Spacer(),

                  Text(
                    "\$${subTotal.toStringAsFixed(2)}",
                    style: TextStyle(fontWeight: .bold, fontSize: 18),
                  ),
                ],
              ),

              Row(
                children: [
                  Text(
                    "VAT (%)",
                    style: TextStyle(color: Colors.grey[600], fontSize: 18),
                  ),
                  const Spacer(),
                  const Text(
                    "\$0.00",
                    style: TextStyle(fontWeight: .bold, fontSize: 18),
                  ),
                ],
              ),

              Row(
                children: [
                  Text(
                    "Shipping fee",
                    style: TextStyle(color: Colors.grey[600], fontSize: 18),
                  ),
                  Spacer(),
                  Text(
                    "\$$shipping",
                    style: TextStyle(fontWeight: .bold, fontSize: 18),
                  ),
                ],
              ),

              const Divider(height: 25),

              Row(
                children: [
                  Text("Total", style: TextStyle(fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),

                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        "Go To Checkout",
                        style: TextStyle(color: Colors.white),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget book(
    String name,
    double price,
    String imageUrl,
    int items,
    VoidCallback plus,
    VoidCallback minus,
  ) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Image.asset(imageUrl, height: 100, width: 100),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: .start,
            children: [Text(name), Text("\$${price.toString()}")],
          ),
          Spacer(),

          Row(
            children: [
              IconButton(onPressed: minus, icon: const Icon(Icons.remove)),

              Text(items.toString()),

              IconButton(onPressed: plus, icon: const Icon(Icons.add)),
            ],
          ),
        ],
      ),
    );
  }
}
