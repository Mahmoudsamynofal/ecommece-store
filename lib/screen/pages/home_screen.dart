import 'package:electronic_app/model/models.dart';
import 'package:electronic_app/screen/pages/import_pages.dart';
import 'package:electronic_app/services/firebase_firestore.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  var nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Categories>>(
      stream: FirebaseFirestoreServices().getCategoriesSteam(),
      builder: (BuildContext context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        } else if (snapshot.hasData) {
          List<Categories> categoriesList = snapshot.data!;
          print("=========================");
          print(categoriesList.length);
          print("=========================");

          return Scaffold(
            appBar: AppBarHedder(
              nameController: nameController,
              isHomeScreen: true,
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Offer your love",
                        style: h4Bold.merge(TextStyle(color: black)),
                      ),
                      ElvatedButonText(
                        butonText: "View All",
                        buttonColor: const Color.fromARGB(255, 71, 52, 52),
                        onpressed: () {},
                      ),
                    ],
                  ),
                  StreamBuilder<List<Product>>(
                    stream: FirebaseFirestoreServices().getPrudctsOfferSteam(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasData) {
                        var offerProducts = snapshot.data!;
                        print("+++++++++++++++++++++++++");
                        print(offerProducts.length);
                        print("+++++++++++++++++++++++++");

                        return SizedBox(
                          height: 400,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: offerProducts.length,
                            itemBuilder: (context, index) {
                              return PruductCard(product: offerProducts[index]);
                            },
                          ),
                        );
                      } else {
                        return Center(child: Text("No Offer Products Found"));
                      }
                    },
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Categorys",
                    style: h4Bold.merge(TextStyle(color: black)),
                  ),
                  GridView.builder(
                    padding: EdgeInsets.all(15),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: categoriesList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.6,
                    ),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () {
                            print("55555555555555555555555555550");
                            print(categoriesList[index].name);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CatogryProduct(
                                  categoryName: categoriesList[index].name,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            width: 300,
                            height: 250,

                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 249, 228, 228),
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: 85,
                                  height: 100,
                                  child: Image(
                                    image: NetworkImage(
                                      categoriesList[index].image,
                                    ),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  categoriesList[index].name,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Best Selling",
                        style: h4Bold.merge(TextStyle(color: black)),
                      ),
                      ElvatedButonText(
                        butonText: "View All",
                        buttonColor: const Color.fromARGB(255, 71, 52, 52),
                        onpressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            bottomNavigationBar: BottomNaveBars(),
          );
        } else {
          return Scaffold(body: Center(child: Text("No Data Found")));
        }
      },
    );
  }
}
