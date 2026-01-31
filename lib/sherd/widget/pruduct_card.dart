import 'package:electronic_app/model/models.dart';
import 'package:electronic_app/screen/pages/detials_product.dart';
import 'package:electronic_app/sherd/themes/color.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class PruductCard extends StatefulWidget {
  PruductCard({super.key, required this.product});
  final Product product;

  @override
  State<PruductCard> createState() => _PruductCardState();
}

class _PruductCardState extends State<PruductCard> {
  int quantity = 0;
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,

      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: SizedBox(
                width: 200,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      color: const Color.fromARGB(255, 141, 250, 224),
                      child: Text(
                        "Exclusive online offer",
                        style: TextStyle(
                          color: Colors.teal,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),
            SizedBox(
              height: 170,
              width: 230,

              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetialsProduct(product: widget.product),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image(
                          image: NetworkImage(widget.product.images[0]),
                          height: 150,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: quantity == 0
                          ? GestureDetector(
                              onTap: () {
                                setState(() {
                                  quantity++;
                                });
                              },
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: orange,
                                ),
                                child: Icon(Icons.add, color: white),
                              ),
                            )
                          : Container(
                              height: 35,
                              decoration: BoxDecoration(
                                color: orange,
                                borderRadius: BorderRadius.circular(22),
                              ),

                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      if (quantity > 0) {
                                        setState(() {
                                          quantity--;
                                        });
                                      }
                                    },
                                    icon: Icon(Icons.remove, color: white),
                                  ),
                                  Text(
                                    quantity.toString(),
                                    style: TextStyle(
                                      color: white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        quantity++;
                                      });
                                    },
                                    icon: Icon(Icons.add, color: white),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),

            Text(
              widget.product.brand,
              style: TextStyle(fontSize: 14, color: grey),
            ),
            Text(
              widget.product.description,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8),
            Text(
              "${widget.product.price} pounds",
              
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: black,
              ),
            ),
            Row(
              children: [
                Icon(Icons.local_offer, color: Colors.green),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    "Additional discount of ${widget.product.oldPrice} pounds",
                    style: TextStyle(color: Colors.green, fontSize: 10),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
