import 'package:electronic_app/model/models.dart';
import 'package:electronic_app/screen/pages/import_pages.dart';
import 'package:electronic_app/sherd/widget/imge_in_proudact_details.dart';
import 'package:electronic_app/sherd/widget/proudact_detials_tabs.dart';

// ignore: must_be_immutable
class DetialsProduct extends StatelessWidget {
  DetialsProduct({super.key, required this.product});
  final Product product;
  List<String> imgeUrl = [
    "https://pngimg.com/uploads/iphone16/iphone16_PNG39.png",
    "https://m.media-amazon.com/images/I/71ZDY57yTQL._SL1500_.jpg",
    "https://images.rawpixel.com/image_png_social_portrait/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvbHIvczg5LXBvbS0wMDk0LTAzLW1vY2t1cC5wbmc.png",
  ];
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarHedder(nameController: nameController, isHomeScreen: false),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        // decoration: BoxDecoration(color: white,boxShadow: [BoxShadow(color: black,blurRadius: 4)]),
        child: ElevatedButton(
          onPressed: () {},
          child: Text(
            "Add to basket",
            style: TextStyle(
              fontSize: 16,
              color: white,
              fontWeight: FontWeight.bold,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 253, 62, 37),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImgeInProudactDetails(imgeProduct: product.images),
              Text(product.brand, style: TextStyle(color: grey, fontSize: 20)),
              Text(
                product.description,
                style: TextStyle(color: black),
                maxLines: 10,
              ),
              Row(
                children: [
                  Text(
                    "${product.price} pounds",
                    style: title1Bold.merge(
                      TextStyle(color: const Color.fromARGB(255, 253, 62, 37)),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "${product.oldPrice} ",
                    style: title2Bold.merge(
                      TextStyle(
                        color: grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                ],
              ),
              Divider(height: 40, thickness: 0.5, color: grey),
              ProudactDetialsTabs(),
            ],
          ),
        ),
      ),
    );
  }
}
