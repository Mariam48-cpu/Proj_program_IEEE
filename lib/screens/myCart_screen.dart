import 'package:flutter/material.dart';
import 'package:session8_program/Model/card_product_dtaModel.dart';
import 'package:session8_program/screens/notification_screen.dart';

import 'package:session8_program/screens/signUp_screen.dart';
import 'package:session8_program/widgets/card_product.dart';

class myCartScreen extends StatefulWidget {
  const myCartScreen({super.key});

  @override
  State<myCartScreen> createState() => _myCartScreenState();
}

class _myCartScreenState extends State<myCartScreen> {
  List<CardProductDtamodel> productData = [
    CardProductDtamodel(
      image: "assets/cate5.png",
      title: "Regular Fit Slogan",
      price: 20.99,
      totalPrice: 0.0,
    ),
    CardProductDtamodel(
      image: "assets/cate4.png",
      title: "Regular Fit Slogan",
      price: 27.12,
      totalPrice: 0.0,
    ),
  ];

  double vat = 0.0;
  double shipping = 30.0;
  double price = 20.99;
  double price2 = 27.12;
  @override
  Widget build(BuildContext context) {
    double subTotal = 0;
    for (var item in productData) {
      subTotal += item.counter * item.price;
    }
    double total = subTotal + shipping - vat;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "My Card",
          style: TextStyle(
            color: Color(0xff121212),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationScreen()),
              );
            },
            icon: Icon(
              Icons.notifications_none_outlined,
              color: Color(0xff121212),
              size: 30,
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardProduct(
              productData: productData,
              update: () {
                setState(() {});
              },
            ),
            SizedBox(height: 10),

              Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Sub-total",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Spacer(),
                      Text(
                        "\$${subTotal.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        "VAT(%)",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Spacer(),
                      Text(
                        "\$${vat.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        "Shipping Fee",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Spacer(),

                      Text(
                        (productData.every((item) => item.counter == 0))
                            ? "0"
                            : "\$${shipping.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 2),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        (productData.every((item) => item.counter == 0)) 
                            ? "0.0"
                            : "\$${total.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      "Go To Checkout >>",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
