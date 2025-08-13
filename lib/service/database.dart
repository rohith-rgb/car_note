import 'package:cloud_firestore/cloud_firestore.dart';

class DataBaseHelper {
  //add the details
  Future addCarDetail(Map<String, dynamic> carInfo, String id) async {
    return await FirebaseFirestore.instance
        .collection('Car')
        .doc(id)
        .set(carInfo);
  }

  // get or retrive the details
  Future<Stream<QuerySnapshot>> getAllCarDetail() async {
    return await FirebaseFirestore.instance.collection('Car').snapshots();
  }

  //update the detials
  Future updateCar(String id, Map<String, dynamic> updateDetails) async {
    return await FirebaseFirestore.instance
        .collection('Car')
        .doc(id)
        .update(updateDetails);
  }

  // delete operation
  Future deleteCar(String id) async {
    return await FirebaseFirestore.instance.collection('Car').doc(id).delete();
  }
}
