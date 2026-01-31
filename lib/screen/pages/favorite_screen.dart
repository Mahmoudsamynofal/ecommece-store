import 'package:electronic_app/screen/pages/import_pages.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        shadowColor: grey,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),
        elevation: 5,
        title: Text(
          "Menu Favorite",
          style: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ShopingScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 100),
              Icon(Icons.favorite, size: 150, color: Colors.grey),
              SizedBox(height: 20),
              Text(
                "add products favorite products yet.",
                style: TextStyle(fontSize: 22, color: Colors.black,fontWeight: FontWeight.bold),
              ),
              Text("Start Adding your favorite products and experience the best shoping easyly.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),textAlign: TextAlign.center),
              SizedBox(height: 30),
             SizedBox(
              width: 250,
              child: ElvatedButonText(onpressed: () {  }, butonText: 'Start Shopping'))
            ],
          ),
        ),
      ),
    );
  }
}
