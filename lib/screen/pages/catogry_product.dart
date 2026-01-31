import 'package:electronic_app/services/firebase_firestore.dart';
import 'package:electronic_app/sherd/widget/app_bar_hedder.dart';
import 'package:electronic_app/sherd/widget/pruduct_card.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CatogryProduct extends StatelessWidget {
  CatogryProduct({super.key,required this.categoryName});
  TextEditingController contorler = TextEditingController();
  String categoryName ;
 
  

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestoreServices().getPrudctsSteam(categoryName),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        } else if (snapshot.hasData) {
          print(categoryName);
          var prudctsList = snapshot.data;
          print("++++++++++++++++++++++++++++++");

          print(prudctsList.length);
          print("++++++++++++++++++++++++++++++");
          return Scaffold(
            appBar: AppBarHedder(
              nameController: contorler,
              isHomeScreen: false,
            ),
            body: Column(
              children: [
                SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    itemCount: prudctsList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 0.5,
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, Index) {
                      return PruductCard(product: prudctsList[Index]);
                    },
                  ),
                ),
              ],
            ),
          );
        } else {
          return Scaffold(body: Center(child: Text("No data")));
        }
      },
    );
  }
}
