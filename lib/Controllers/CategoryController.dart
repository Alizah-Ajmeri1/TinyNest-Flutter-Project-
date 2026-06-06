import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:miniproject/Models/CategoryModel.dart';

class CategoryController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  var CategoryList = <CatgegoryModel>[].obs;
  RxList categoryList = [].obs;
  Future<void> AddCategory(
    String name,
    Uint8List imageBytes,
    String section,
  ) async {
    try {
      String base64Image = base64Encode(imageBytes);
      DocumentReference docRef = firestore.collection("categories").doc();
      CatgegoryModel catgegoryModel = CatgegoryModel(
        catgId: docRef.id,
        catgName: name,
        catgImage: base64Image,
        section: section,
      );
      await docRef.set(catgegoryModel.toMap());
      Get.snackbar("Success", "Category Added Successfully");
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }
  // FETCH
  Future<void> FetchCategory() async {
    try {
      QuerySnapshot snapshot = await firestore.collection("categories").get();

      var catList = snapshot.docs.map((doc) {
        return CatgegoryModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();

      CategoryList.value = catList;
    } catch (e) {
      Get.snackbar("Error", "Something went wrong...");
    }
  }

  // DELETE
  Future<void> deleteCategory(String id) async {
    await firestore.collection("categories").doc(id).delete();
    FetchCategory();
  }

  // UPDATE
  Future<void> updateCategory(
    String id,
    String name,
    Uint8List? imageBytes,
    String section,
  ) async {
    try {
      Map<String, dynamic> data = {"catgName": name, "section": section};

      if (imageBytes != null) {
        data["catgImage"] = base64Encode(imageBytes);
      }

      await firestore.collection("categories").doc(id).update(data);

      Get.snackbar("Success", "Category Updated");
      FetchCategory();
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  List<CatgegoryModel> getCategoriesBySection(String sectionName) {
    return CategoryList.where(
      (cat) => cat.section.toLowerCase() == sectionName.toLowerCase(),
    ).toList();
  }
}
