
import 'package:electronic_app/screen/pages/catogry_product.dart';
import 'package:electronic_app/sherd/themes/color.dart';
import 'package:electronic_app/sherd/themes/text.dart';
import 'package:electronic_app/sherd/widget/botom_nave_bar.dart';
import 'package:flutter/material.dart';

class ShopingScreen extends StatelessWidget {
  const ShopingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: white),
        ),
        backgroundColor: black,
        title: Text("E.lectronic", style: title1Bold),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.shopping_cart, color: white, size: 30),
          ),
        ],
      ),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(height: 80),
              Icon(Icons.add_shopping_cart, color: grey, size: 150),
              SizedBox(height: 10),

              Text(
                "Add proudect her and start shoping",
                style: TextStyle(
                  color: black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("Add proudect car shoping and loking her"),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  // Navigator.pushReplacement(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => CatogryProduct()),
                  // );
                },
                child: Text(
                  "shoping now",
                  style: TextStyle(
                    fontSize: 20,
                    color: white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    const Color.fromRGBO(244, 54, 6, 1),
                  ),
                ),
              ),
              SizedBox(height: 100),

              Container(
                decoration: BoxDecoration(color: black),
                width: double.infinity,
                height: 300,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.phone_rounded,
                              color: white,
                              size: 40,
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "phone us",
                                style: title1Bold.merge(
                                  TextStyle(color: white),
                                ),
                              ),
                              Text(
                                "192255",
                                style: TextStyle(color: grey, fontSize: 16),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Container(
                          width: double.infinity,
                          color: grey,
                          height: 1,
                        ),
                      ),
                      Text(
                        "All most need",
                        style: title1Bold.merge(TextStyle(color: white)),
                      ),
                      Text(
                        "Electronic",
                        style: TextStyle(color: grey, fontSize: 16),
                      ),
                      Text(
                        "Tablet",
                        style: TextStyle(color: grey, fontSize: 16),
                      ),
                      Text(
                        "phone",
                        style: TextStyle(color: grey, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNaveBars(),
    );

  }
}
