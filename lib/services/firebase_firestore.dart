import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electronic_app/model/models.dart';

class FirebaseFirestoreServices {
  var ColRefCategory = FirebaseFirestore.instance.collection("categories");
  var ColRefPrudcts = FirebaseFirestore.instance.collection("prouducts");

  Stream<List<Categories>> getCategoriesSteam() {
    return ColRefCategory.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => Categories().fromMap(doc.data())).toList(),
    );
  }

  Stream<List<Product>> getPrudctsSteam(String categoryName)  {
    return  ColRefPrudcts.where(
      "category",
      isEqualTo: categoryName,
    ).snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => Product().fromMap(doc.data())).toList(),
    );
  }
  Stream<List<Product>> getPrudctsOfferSteam() {
    return ColRefPrudcts.where(
      "isOffer",
      isEqualTo: true,
    ).snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => Product().fromMap(doc.data())).toList(),
    );
  }
}
