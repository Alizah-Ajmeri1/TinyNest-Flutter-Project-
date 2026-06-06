import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class GetUserDataController extends GetxController{
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  Future<List<QueryDocumentSnapshot>>getUserData(String userId) async{
   final QuerySnapshot userData = await firestore.collection("users").where("userId", isEqualTo: userId).get();
   return userData.docs;
  }
}